// What a run knows about Continuations: the labels counted over a class's test methods and its @TestSetup, the responses a test method and its jobs set, and the callback it may invoke (cases tests/Tst_Continuation).
import { ApexException, NotImplementedError, type SourceLoc, type UserMethod, type Value } from '@napex/apex-model';

export interface ContinuationCounter {
  made: number;
}

export type Responses = Map<string, Value>;

const refused = (type: string, message: string) => Object.assign(new ApexException(type, message), { systemCode: true });
const nullArgument = (message: string) => refused('System.NullPointerException', message);
const typeRefused = (message: string) => refused('System.TypeException', message);

export function nextLabel(counter: ContinuationCounter, request: Value): string {
  if (request === null) throw nullArgument('Argument cannot be null.');
  return `Continuation-${++counter.made}`;
}

export function setContinuationResponse(held: Responses, label: Value, response: Value, loc: SourceLoc): void {
  if (label === null && response === null) throw new NotImplementedError('Test.setContinuationResponse with a null label and a null response', loc);
  if (label === null) throw nullArgument('Null label');
  if (response === null) throw nullArgument('Null response');
  if (label.t !== 'String') throw new NotImplementedError('Test.setContinuationResponse with a label that is not a String', loc);
  held.set(label.v, response);
}

export function continuationResponse(held: Responses, label: Value, loc: SourceLoc): Value {
  if (label?.t !== 'String') return null;
  const found = held.get(label.v);
  if (found !== undefined) return found;
  const wanted = label.v.toLowerCase();
  if ([...held.keys()].some((k) => k.toLowerCase() === wanted)) {
    throw new NotImplementedError('Continuation.getResponse for a label in another letter case', loc);
  }
  return null;
}

export interface Invoked {
  controller: Value;
  continuation: Value;
  method: Value;
}

export interface Controller {
  methods(name: string): readonly UserMethod[] | null;
  namesClass(): boolean;
}

const UNRECORDED_NAMES = new Set(['', 'clone', 'equals', 'hashcode', 'tostring']);

const notFound = (name: string) => typeRefused(`No method '${name}()' on provided controller type.`);

export function continuationCallback({ controller, continuation, method }: Invoked, target: Controller, loc: SourceLoc): UserMethod {
  if (controller === null && continuation === null) throw new NotImplementedError('Test.invokeContinuationMethod with two nulls', loc);
  if (continuation === null) throw nullArgument('Null continuation');
  if (controller === null) throw nullArgument('Null controller');
  if (method?.t !== 'String') throw nullArgument('Continuation.ContinuationMethod is null');
  const name = method.v;
  if (UNRECORDED_NAMES.has(name.toLowerCase())) throw new NotImplementedError(`a continuationMethod named '${name}'`, loc);
  const found = target.methods(name);
  if (!found) {
    if (target.namesClass()) throw notFound(name);
    throw new NotImplementedError('Test.invokeContinuationMethod on a controller that is no object of an Apex class', loc);
  }
  const bare = found.find((m) => !m.parameters);
  if (!bare) throw notFound(name);
  if (bare.stubbed) throw typeRefused('Expected a user-defined type for controller.');
  if (bare.inherited) throw new NotImplementedError('an inherited continuation method', loc);
  if (bare.access !== 'public' && bare.access !== 'global') throw typeRefused(`Method '${name}' on provided controller type is not visible.`);
  return bare;
}
