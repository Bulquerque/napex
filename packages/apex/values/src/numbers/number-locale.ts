// How each locale writes a number: its digits, separators and signs (case tests/Tst_NumberFormatAllLocales).

import { NotImplementedError, type SourceLoc } from '@napex/apex-model';

export interface NumberSymbols {
  group: string;
  decimal: string;
  minus: string;
  zero: string;
  lakh: boolean;
  infinity: string;
  nan: string;
}

const PLAIN = { minus: '-', zero: '0', lakh: false, infinity: '∞', nan: 'NaN' };

const STYLES: [Partial<NumberSymbols> & Pick<NumberSymbols, 'group' | 'decimal'>, locales: string][] = [
  [{ group: '\u00a0', decimal: ',' }, 'af_ZA sq_AL sk_SK es_CR tg_TJ uk_UA af bg cs hu pl sk sq uk be_BY bg_BG cs_CZ en_FI en_ZA en_SE fr_CA de_AT hu_HU pl_PL pt_AO pt_CV pt_MZ pt_PT pt_ST'],
  [{ group: ',', decimal: '.' }, 'am_ET sm_WS sm_US es_DO es_SV es_GT es_HN es_MX es_NI es_PA es_PE es_PR es_US sw_KE tl_PH mi_NZ th_TH ti_ET cy_GB ji_US yo_BJ zu_ZA am cy haw hmn ht ja ji kn ko mi ms mt sm sw th tl zh zu zh_CN_PINYIN zh_CN_STROKE zh_CN zh_MY zh_SG en_AL en_AD en_AG en_AU en_BS en_BB en_BZ en_BM en_BA en_BW en_BR en_BG en_CM en_CA en_KY en_HR en_CY en_CZ en_DM en_ER en_EE en_SZ en_FK en_FJ en_FR en_GM en_GH en_GI en_GR en_GD en_GY en_HK en_HU en_IS en_ID en_IE en_IL en_IT en_JM en_JP en_KE en_LV en_LR en_LI en_LT en_LU en_MG en_MW en_MY en_MT en_MU en_MX en_MC en_ME en_NA en_NZ en_NG en_MK en_NO en_PK en_PG en_PH en_PL en_PT en_RO en_RW en_WS en_SA en_RS en_SC en_SL en_SG en_SX en_SK en_SB en_KR en_ES en_SH en_KN en_LC en_VC en_TW en_TZ en_TH en_TO en_TT en_TR en_UG en_AE en_GB en_US en_VU ht_HT ht_US haw_US hmn_US ja_JP kn_IN ko_KR ms_MY mt_MT'],
  [{ group: '.', decimal: ',', minus: '\u200e-', nan: 'ليس\u00a0رقم\u064bا' }, 'ar_DZ ar_LY ar_MA ar_TN'],
  [{ group: '\u066c', decimal: '\u066b', minus: '\u061c-', zero: '\u0660', nan: 'ليس\u00a0رقم' }, 'ar_BH ar_EG ar_IQ ar_JO ar_KW ar_LB ar_OM ar_QA ar_SA ar_SD ar_AE ar_YE ar'],
  [{ group: '\u00a0', decimal: ',', nan: 'ՈչԹ' }, 'hy_AM hy'],
  [{ group: '.', decimal: ',' }, 'az_AZ ro_MD ro_RO rn_BI sr_BA sr_CS sh_BA sh_CS sr_RS es_AD es_AR es_BO es_CL es_CO es_EC es_PY es_ES es_UY es_VE tr_TR vi_VN bs ca da de el es in is it kl km lb mk nl pt ro sh sr tr vi bs_BA ca_ES da_DK nl_AW nl_BE nl_NL nl_SR en_AT en_BE en_DK en_DE en_NL en_SI fr_LU fr_MA de_BE de_DE de_LU el_CY el_GR is_IS in_ID it_IT kl_GL km_KH lu_CD lb_LU mk_MK ms_BN sh_ME pt_BR'],
  [{ group: ',', decimal: '.', zero: '০', lakh: true }, 'bn_BD bn_IN bn'],
  [{ group: '.', decimal: ',', minus: '−' }, 'eu_ES sl_SI eu hr sl hr_HR'],
  [{ group: '’', decimal: '.', minus: '−' }, 'rm_CH rm'],
  [{ group: '\u00a0', decimal: ',', nan: 'не\u00a0число' }, 'ru_AM ru_BY ru_KZ ru_KG ru_LT ru_MD ru_PL ru_RU ru_UA ru'],
  [{ group: ',', decimal: '.', nan: 'MaL' }, 'so_DJ so_SO'],
  [{ group: '\u00a0', decimal: ',', minus: '−' }, 'sv_FI sv_SE et lt no sv et_EE lt_LT no_NO'],
  [{ group: ',', decimal: '.', lakh: true }, 'ta_IN ta_LK te_IN gu hi ml pa ta te en_IN gu_IN hi_IN ml_IN pa_IN'],
  [{ group: ',', decimal: '.', minus: '\u200e-' }, 'ur_PK iw ur iw_IL'],
  [{ group: '\u00a0', decimal: ',', nan: 'son\u00a0emas' }, 'uz_LATN_UZ'],
  [{ group: '\u00a0', decimal: '.' }, 'xh_ZA xh'],
  [{ group: '\u00a0', decimal: ',', minus: '−', nan: 'epäluku' }, 'fi fi_FI'],
  [{ group: '\u202f', decimal: ',' }, 'fr fr_BE fr_KM fr_FR fr_GN fr_HT fr_MR fr_MC fr_CH fr_WF'],
  [{ group: ',', decimal: '.', nan: 'Nuimh' }, 'ga ga_IE'],
  [{ group: '\u00a0', decimal: ',', nan: 'არ\u00a0არის\u00a0რიცხვი' }, 'ka ka_GE'],
  [{ group: '\u00a0', decimal: ',', nan: 'сан\u00a0емес' }, 'kk kk_KZ'],
  [{ group: '\u00a0', decimal: ',', nan: 'NS' }, 'lv lv_LV'],
  [{ group: ',', decimal: '.', zero: '०', lakh: true }, 'mr mr_IN ne_NP'],
  [{ group: ',', decimal: '.', zero: '၀', nan: 'ဂဏန်းမဟုတ်သော' }, 'my my_MM'],
  [{ group: ',', decimal: '.', nan: '非數值' }, 'zh_HK_STROKE zh_HK zh_MO zh_TW_STROKE zh_TW'],
  [{ group: ',', decimal: '.', zero: '༠', lakh: true, nan: 'ཨང་མད', infinity: 'གྲངས་མེད' }, 'dz_BT'],
  [{ group: '’', decimal: '.' }, 'en_CH de_LI de_CH it_CH'],
  [{ group: '\u00a0', decimal: ',', nan: 'сан\u00a0эмес' }, 'ky_KG'],
  [{ group: '.', decimal: ',', nan: 'ບໍ່\u200bແມ່ນ\u200bໂຕ\u200bເລກ' }, 'lo_LA'],
  [{ group: '\u066c', decimal: '\u066b', minus: '\u200e-\u200e', zero: '\u06f0' }, 'ps_AF'],
];

const BY_LOCALE: ReadonlyMap<string, NumberSymbols> = new Map(
  STYLES.flatMap(([style, locales]) => {
    const symbols = { ...PLAIN, ...style };
    return locales.split(' ').map((locale) => [locale, symbols] as const);
  }),
);

export function numberSymbolsOf(locale: string, loc?: SourceLoc): NumberSymbols {
  const symbols = BY_LOCALE.get(locale);
  if (!symbols) throw new NotImplementedError(`format() of a number in the locale ${locale}`, loc);
  return symbols;
}
