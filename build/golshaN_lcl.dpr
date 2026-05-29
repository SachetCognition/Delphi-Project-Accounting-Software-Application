program golshaN;

{%File 'calc.exe'}

uses
  Interfaces,
  DFMStreamCompat,
  SysUtils,
  Forms,
  untjens_kharid in 'untjens_kharid.pas' {frmjens_kharid},
  Taghvim in 'Taghvim.pas' {_taghvim},
  unt_datamodule1 in 'unt_datamodule1.pas' {DataModule1: TDataModule},
  unt_forosh_property in 'unt_forosh_property.pas' {frm_forosh_property},
  unt_datamodule2 in 'unt_datamodule2.pas' {DataModule2: TDataModule},
  unt_view_forosh_list in 'unt_view_forosh_list.pas' {frm_veiw_forosh_list},
  unt_factor in 'unt_factor.pas' {frm_factor},
  unt_bedeh_bestan in 'unt_bedeh_bestan.pas' {frm_bede_bestan},
  unt_chek_factor in 'unt_chek_factor.pas' {frm_chek_factor},
  unt_chek_no_pas in 'unt_chek_no_pas.pas' {frm_chek_not_pas},
  unt_frm_shakhs_bedehka in 'unt_frm_shakhs_bedehka.pas' {frm_shakhs_bedehkar},
  unt_list_pardakht_ha in 'unt_list_pardakht_ha.pas' {frm_list_pardakht_ha},
  unt_factor_pardakhtha in 'unt_factor_pardakhtha.pas' {frm_factor_pardakhtha},
  Untaddanbar in 'Untaddanbar.pas' {frmaddanbar},
  Unt_dmanbar in 'Unt_dmanbar.pas' {Dmanbar: TDataModule},
  unt_main in 'unt_main.pas' {frm_main},
  Untviewanbar in 'Untviewanbar.pas' {frm_viewanbar},
  Unt_edit_kharid_jens in 'Unt_edit_kharid_jens.pas' {Frm_edit_kharid_jens},
  Unteditgeymatjenspas in 'Unteditgeymatjenspas.pas' {frm_editgeymatjens},
  Untdmlistha in 'Untdmlistha.pas' {Dmlistha: TDataModule},
  Untlistanbarforosh in 'Untlistanbarforosh.pas' {Frm_listanbarforosh},
  Untjens_kharidar in 'Untjens_kharidar.pas' {Frm_jens_kharidar},
  Untlistkharidhayeshakhspas in 'Untlistkharidhayeshakhspas.pas' {frm_kharidhaye_shakhs},
  Unt_jens_foroshandeha in 'Unt_jens_foroshandeha.pas' {frm_jens_foroshandeha},
  Unt_foroshandegan_jens in 'Unt_foroshandegan_jens.pas' {Frm_foroshandegan_jens},
  Unt_paskardancheck in 'Unt_paskardancheck.pas' {Frm_paskardancheck},
  Unt_jadval_bedehkarha in 'Unt_jadval_bedehkarha.pas' {Frm_jadval_bedehkarha},
  Unt_jadval_checkha in 'Unt_jadval_checkha.pas' {frm_jadval_checkha},
  Unt_jadval_checkhaye_pasnashode in 'Unt_jadval_checkhaye_pasnashode.pas' {Frm_jadval_checkhaye_pasnashode},
  Unt_print_anbarkol in 'Unt_print_anbarkol.pas' {Frm_print_anbarkol},
  Unt_print_ajnas_foroshande in 'Unt_print_ajnas_foroshande.pas' {Frm_print_ajnas_foroshande},
  Unt_print_foroshandegan_jens in 'Unt_print_foroshandegan_jens.pas' {Frm_print_foroshandegan_jens},
  Unt_print_jens_kharidar in 'Unt_print_jens_kharidar.pas' {Frm_print_jens_kharidar},
  Unt_jadvalbedehi in 'Unt_jadvalbedehi.pas' {Frm_jedvalbedeh},
  Unt_print_bedehi in 'Unt_print_bedehi.pas' {Frm_print_bedehi},
  Unt_pardakht_bedehi in 'Unt_pardakht_bedehi.pas' {Frm_pardakht_bedehi},
  Unt_jadval_jensin_anbar in 'Unt_jadval_jensin_anbar.pas' {Frm_jadval_jensin_anbar},
  Unt_print_jens_inanbar in 'Unt_print_jens_inanbar.pas' {Frm_print_jens_inanbar},
  Unt_anbar_jadid in 'Unt_anbar_jadid.pas' {frm_anbar_jadid},
  Unt_moshakhasat_anbarha in 'Unt_moshakhasat_anbarha.pas' {Frm_moshakhasat_anbarha},
  Unt_mmoshakhasat_shakhs in 'Unt_mmoshakhasat_shakhs.pas' {Frm_mmoshakhasat_shakhs},
  Unt_search in 'Unt_search.pas' {Frm_search},
  Unt_factor_search in 'Unt_factor_search.pas' {Frm_factor_search},
  Unt_print_mohasebe_kharid in 'Unt_print_mohasebe_kharid.pas' {Frm_print_mohasebe_kharid},
  Unt_prinr_tasfie in 'Unt_prinr_tasfie.pas' {Frm_prinr_tasfie},
  Unt_shakhs_jadid in 'Unt_shakhs_jadid.pas' {Frm_shakhs_jadid},
  Unt_backup in 'Unt_backup.pas' {Frm_backup},
  unt_login in 'unt_login.pas' {Frm_login},
  Unt_login_change in 'Unt_login_change.pas' {Frm_login_change},
  Untserial in 'Untserial.pas' {frmgetserial},
  Unt_return_backup in 'Unt_return_backup.pas' {Frm_return_backup},
  Unt_Datamarchive in 'Unt_Datamarchive.pas' {Datamarchive: TDataModule},
  Unt_saljadid in 'Unt_saljadid.pas' {Frm_saljadid},
  unt_factor_roz in 'unt_factor_roz.pas' {frm_factor_roz},
  unt_pint_factor_roz in 'unt_pint_factor_roz.pas' {frm_pint_factor_roz},
  unt_pardakht_shoma in 'unt_pardakht_shoma.pas' {Frm_pardakht_shoma},
  unt_gozaresh_tarkibi in 'unt_gozaresh_tarkibi.pas' {frm_gozaresh_tarkibi},
  unt_print_gozaresh_tarkibi in 'unt_print_gozaresh_tarkibi.pas' {frm_print_gozaresh_tarkibi},
  unt_gozaresh_tarkibi_mpshtari in 'unt_gozaresh_tarkibi_mpshtari.pas' {Frm_gozaresh_tarkibi_mpshtari},
  unt_print_gozaresh_tarkibi_kharidar in 'unt_print_gozaresh_tarkibi_kharidar.pas' {Frm_print_gozaresh_tarkibi_kharidar},
  unt_yaddasht_jadid in 'unt_yaddasht_jadid.pas' {frm_yaddasht_jadid},
  Unt_sefaresh_jadid in 'Unt_sefaresh_jadid.pas' {Frm_sefaresh_jadid},
  Unt_show_sefaresh in 'Unt_show_sefaresh.pas' {frm_show_sefaresh},
  unt_hazf_sefaresh in 'unt_hazf_sefaresh.pas' {frm_hazf_sefaresh},
  unt_show_yaddasht in 'unt_show_yaddasht.pas' {frm_show_yaddasht},
  unt_hazf_yaddasht in 'unt_hazf_yaddasht.pas' {Frm_hazf_yaddasht},
  unt_pish_forosh in 'unt_pish_forosh.pas' {Frm_pish_forosh},
  unt_add_bank in 'unt_add_bank.pas' {frm_add_bank},
  unt_moshkhasat_bank in 'unt_moshkhasat_bank.pas' {frm_moshkhasat_bank},
  unt_daste_check_jadid in 'unt_daste_check_jadid.pas' {frm_daste_check_jadid},
  unt_entekhab_check in 'unt_entekhab_check.pas' {frm_entekhab_check},
  unt_pish_kharid in 'unt_pish_kharid.pas' {frm_pish_kharid},
  unt_add_jens_to_pishkharid in 'unt_add_jens_to_pishkharid.pas' {Frm_add_jens_to_pishkharid},
  unt_check_pardakhti_shoma in 'unt_check_pardakhti_shoma.pas' {frm_check_pardakhti_shoma},
  unt_add_vahed in 'unt_add_vahed.pas' {Frm_add_vahed},
  unt_print_pish_factor in 'unt_print_pish_factor.pas' {Frm_print_pish_factor},
  unt_print_check_pardakhti in 'unt_print_check_pardakhti.pas' {Frm_print_check_pardakhti},
  unt_eslah_forosh in 'unt_eslah_forosh.pas' {frm_eslah_forosh},
  unt_elsah in 'unt_elsah.pas' {frm_elsah},
  unt_eslah_new_value in 'unt_eslah_new_value.pas' {frm_eslah_new_value},
  unt_auto_backup in 'unt_auto_backup.pas' {Frm_auto_backup},
  unt_sandog_jadid in 'unt_sandog_jadid.pas' {Frm_sandog_jadid},
  unt_gozaresh_az_sandog in 'unt_gozaresh_az_sandog.pas' {Frm_gozaresh_az_sandog},
  unt_khoroj_az_sandog in 'unt_khoroj_az_sandog.pas' {Frm_khorojha_az_sandog},
  unt_dabare in 'unt_dabare.pas' {frm_dabare},
  unt_DataM_final in 'unt_DataM_final.pas' {DataM_final: TDataModule},
  unt_entekhab_check_baraye_forosh in 'unt_entekhab_check_baraye_forosh.pas' {Frm_entekhab_check_baraye_forosh},
  unt_pint_factor_kol_roz in 'unt_pint_factor_kol_roz.pas' {frm_pint_factor_kol_roz},
  unt_eslahe_forosh_checkha in 'unt_eslahe_forosh_checkha.pas' {frm_eslahe_forosh_checkha},
  unt_eslahe_forosh_naghd in 'unt_eslahe_forosh_naghd.pas' {frm_eslahe_forosh_naghd},
  unt_eslahe_forosh_hazf in 'unt_eslahe_forosh_hazf.pas' {frm_eslahe_forosh_hazf},
  unt_eslah_forosh_add_jens in 'unt_eslah_forosh_add_jens.pas' {frm_eslah_forosh_add_jens},
  unt_eslah_sal in 'unt_eslah_sal.pas' {frm_eslah_sal},
  unt_eslah_vahed in 'unt_eslah_vahed.pas' {frm_eslah_vahed},
  unt_eslah_vahed_jens_anbar in 'unt_eslah_vahed_jens_anbar.pas' {frm_eslah_vahed_jens_anbar},
  unt_eslahe_daste_checkha in 'unt_eslahe_daste_checkha.pas' {frm_eslahe_daste_checkha},
  unt_eslah_pardakhthaye_kharidar in 'unt_eslah_pardakhthaye_kharidar.pas' {frm_eslah_pardakhthaye_kharidar},
  unt_eslah_pardakhtha_be_foroshnde in 'unt_eslah_pardakhtha_be_foroshnde.pas' {frm_eslah_pardakhtha_be_foroshnde},
  unt_eslah_kharid in 'unt_eslah_kharid.pas' {frm_eslah_kharid},
  unt_eslah_kharid_add_jens in 'unt_eslah_kharid_add_jens.pas' {frm_eslah_kharid_add_jens},
  unt_eslahe_kharid_checkha in 'unt_eslahe_kharid_checkha.pas' {frm_eslahe_kharid_checkha},
  unt_eslahe_kharid_hazf in 'unt_eslahe_kharid_hazf.pas' {frm_eslahe_kharid_hazf},
  unt_eslahe_kharid_naghd in 'unt_eslahe_kharid_naghd.pas' {frm_eslahe_kharid_naghd},
  unt_eslah_kharid_tedad in 'unt_eslah_kharid_tedad.pas' {frm_eslah_kharid_tedad},
  Unt_add_bank1 in 'Unt_add_bank1.pas' {frm_add_bank1},
  unt_DataM_final1 in 'unt_DataM_final1.pas' {DataM_final1: TDataModule},
  unt_DataM_forosh in 'unt_DataM_forosh.pas' {DataM_forosh: TDataModule},
  unt_print_bank2 in 'unt_print_bank2.pas' {Frm_print_bank2},
  unt_print_bank in 'unt_print_bank.pas' {frm_print_bank},
  unt_frm_eslah_bank in 'unt_frm_eslah_bank.pas' {frm_eslah_bank},
  unt_print_gozaresh_az_sandogh in 'unt_print_gozaresh_az_sandogh.pas' {frm_print_gozaresh_az_sandogh},
  unt_search_bank in 'unt_search_bank.pas' {Frm_search_bank},
  unt_amaliate_roz in 'unt_amaliate_roz.pas' {frm_amaliate_roz},
  unt_print_amaliat_roz in 'unt_print_amaliat_roz.pas' {frm_print_amaliat_roz},
  unt_print_sefaresh in 'unt_print_sefaresh.pas' {frm_print_sefaresh},
  unt_print_yaddasht in 'unt_print_yaddasht.pas' {frm_print_yaddasht},
  unt_moshakhasat in 'unt_moshakhasat.pas' {frm_moshakhasat},
  unt_print_moshakhasat in 'unt_print_moshakhasat.pas' {frm_print_moshakhasat},
  unt_show_jens_baraye_entekhab_kharid in 'unt_show_jens_baraye_entekhab_kharid.pas' {frm_show_jens_baraye_entekhab_kharid},
  unt_takhfife_forosh in 'unt_takhfife_forosh.pas' {frm_takhfife_forosh},
  unt_factore_kharid in 'unt_factore_kharid.pas' {frm_factore_kharid},
  unt_print_temp_factore_forosh in 'unt_print_temp_factore_forosh.pas' {frm_print_temp_factore_forosh},
  unt_vrode_geymate_jadid in 'unt_vrode_geymate_jadid.pas' {frm_vrode_geymate_jadid},
  unt_entekhabe_noe_virayesh_geymat in 'unt_entekhabe_noe_virayesh_geymat.pas' {frm_entekhabe_noe_virayesh_geymat},
  unt_entekhbe_sherkat in 'unt_entekhbe_sherkat.pas' {frm_entekhbe_sherkat},
  unt_emale_darsadie_geymat_roye_hame in 'unt_emale_darsadie_geymat_roye_hame.pas' {frm_emale_darsadie_geymat_roye_hame},
  unt_show_tozihate_geymat in 'unt_show_tozihate_geymat.pas' {frm_show_tozihate_geymat},
  unt_vorode_geymate_foroshe_dasi in 'unt_vorode_geymate_foroshe_dasi.pas' {frm_vorode_geymate_foroshe_dasi},
  unt_DataModule_sod in 'unt_DataModule_sod.pas' {DataModule_sod: TDataModule},
  unt_sode_foroshe_ajnas in 'unt_sode_foroshe_ajnas.pas' {frm_sode_foroshe_ajnas},
  unt_print_factore_kharid in 'unt_print_factore_kharid.pas' {frm_print_factore_kharid},
  unt_entekhabe_kharidar in 'unt_entekhabe_kharidar.pas' {frm_entekhabe_kharidar},
  unt_entekhab_foroshande in 'unt_entekhab_foroshande.pas' {frm_entekhab_foroshande},
  unt_daste_check_jadid2 in 'unt_daste_check_jadid2.pas' {frm_daste_check_jadid2},
  unt_vorode_jense_motefarege in 'unt_vorode_jense_motefarege.pas' {frm_vorode_jense_motefarege},
  unt_jabejaei_first in 'unt_jabejaei_first.pas' {frm_jabejaei_first},
  unt_jabejaei_second in 'unt_jabejaei_second.pas' {frm_jabejaei_second},
  unt_ajnase_makane_magsad in 'unt_ajnase_makane_magsad.pas' {frm_ajnase_makane_magsad},
  unt_show_tozihate_jense_anbar in 'unt_show_tozihate_jense_anbar.pas' {frm_show_tozihate_jense_anbar},
  unt_hazfe_jans_az_Anbar in 'unt_hazfe_jans_az_Anbar.pas' {frm_hazfe_jans_az_Anbar},
  unt_menoye_mavarede_jadid in 'unt_menoye_mavarede_jadid.pas' {frm_menoye_mavarede_jadid},
  unt_eslahe_bedehi_kharidaran in 'unt_eslahe_bedehi_kharidaran.pas' {frm_eslahe_bedehi_kharidaran},
  unt_eslahe_bedehi_foroshandegan in 'unt_eslahe_bedehi_foroshandegan.pas' {frm_eslahe_bedehi_foroshandegan},
  unt_joziate_eslahe_bedehe_kharidar in 'unt_joziate_eslahe_bedehe_kharidar.pas' {frm_joziate_eslahe_bedehe_kharidar},
  unt_joziate_eslahe_bedehe_foroshande in 'unt_joziate_eslahe_bedehe_foroshande.pas' {frm_joziate_eslahe_bedehe_foroshande},
  unt_gozaresh_az_vorodi_khoroji_anbar in 'unt_gozaresh_az_vorodi_khoroji_anbar.pas' {frm_gozaresh_az_vorodi_khoroji_anbar},
  unt_hazfe_gozaresh_anbar in 'unt_hazfe_gozaresh_anbar.pas' {frm_hazfe_gozaresh_anbar},
  unt_print_gozaresh_anbar in 'unt_print_gozaresh_anbar.pas' {frm_print_gozaresh_anbar},
  unt_print_sosde_ajnas in 'unt_print_sosde_ajnas.pas' {frm_print_sosde_ajnas},
  unt_akharin_amaliate_ejra in 'unt_akharin_amaliate_ejra.pas' {frm_akharin_amaliate_ejra},
  unt_DataM_sp in 'unt_DataM_sp.pas' {DataM_sp: TDataModule},
  unt_datam_sp_eslahe_forosh in 'unt_datam_sp_eslahe_forosh.pas' {datam_sp_eslahe_forosh: TDataModule},
  unt_Dm_sp_backup in 'unt_Dm_sp_backup.pas' {Dm_sp_backup: TDataModule},
  unt_eslahe_keraye_kharid in 'unt_eslahe_keraye_kharid.pas' {frm_eslahe_keraye_kharid},
  unt_eslahe_forosh_takhif in 'unt_eslahe_forosh_takhif.pas' {frm_eslahe_forosh_takhif},
  unt_eslahe_jens in 'unt_eslahe_jens.pas' {frm_eslahe_jens},
  unt_anbarhaye_havie_jens in 'unt_anbarhaye_havie_jens.pas' {frm_anbarhaye_havie_jens},
  unt_Dm_zayeat_marjoei in 'unt_Dm_zayeat_marjoei.pas' {Dm_zayeat_marjoei: TDataModule},
  unt_sabte_marjo_zayeat in 'unt_sabte_marjo_zayeat.pas' {frm_sabte_marjo_zayeat},
  unt_print_factore_kharid_zayeat in 'unt_print_factore_kharid_zayeat.pas' {frm_print_factore_kharid_zayeat},
  unt_eslahe_zayeat in 'unt_eslahe_zayeat.pas' {frm_eslahe_zayeat},
  unt_print_factore_kharid_marjoei in 'unt_print_factore_kharid_marjoei.pas' {frm_print_factore_kharid_marjoei},
  unt_eslahe_marjoei in 'unt_eslahe_marjoei.pas' {frm_eslahe_marjoei},
  unt_tozihat in 'unt_tozihat.pas' {frm_tozihat},
  unt_print_fo2 in 'unt_print_fo2.pas' {Frm_print_fo2},
  Unt_search_inkharid in 'Unt_search_inkharid.pas' {Frm_search_inkharid},
  unt_taraze_mali in 'unt_taraze_mali.pas' {frm_taraze_mali},
  unt_DataM_hazineha in 'unt_DataM_hazineha.pas' {DataM_hazineha: TDataModule},
  unt_onvane_hazineha in 'unt_onvane_hazineha.pas' {frm_onvane_hazineha},
  unt_sabte_hazine in 'unt_sabte_hazine.pas' {frm_sabte_hazine},
  unt_show_hazineha in 'unt_show_hazineha.pas' {frm_show_hazineha},
  unt_shoe_hazine_onvan in 'unt_shoe_hazine_onvan.pas' {frm_shoe_hazine_onvan},
  unt_rahnemaye_mianbor in 'icon\unt_rahnemaye_mianbor.pas' {frm_rahnemaye_mianbor},
  unt_DataM_joziate_taraz in 'unt_DataM_joziate_taraz.pas' {DataM_joziate_taraz: TDataModule},
  unt_joziate_bank in 'unt_joziate_bank.pas' {frm_joziate_bank},
  unt_joziate_sandog in 'unt_joziate_sandog.pas' {frm_joziate_sandog},
  unt_joziate_hazine in 'unt_joziate_hazine.pas' {frm_joziate_hazine},
  unt_variz_be_sarmaye in 'unt_variz_be_sarmaye.pas' {frm_variz_be_sarmaye},
  unt_joziate_makan in 'unt_joziate_makan.pas' {frm_joziate_makan},
  unt_ajnase_vorodi_be_eftetahie in 'unt_ajnase_vorodi_be_eftetahie.pas' {frm_ajnase_vorodi_be_eftetahie},
  unt_forosh_fishi in 'unt_forosh_fishi.pas' {frm_forosh_fishi},
  unt_print_fo in 'unt_print_fo.pas' {Frm_print_fo},
  unt_tedad in 'unt_tedad.pas' {frm_tedad},
  unt_eslahe_geymate_kharide_jens in 'unt_eslahe_geymate_kharide_jens.pas' {frm_eslahe_geymate_kharide_jens},
  unt_sleep in 'unt_sleep.pas' {frm_sleep},
  unt_karbar in 'unt_karbar.pas' {frm_karbar},
  unt_sathe_dastrasi in 'unt_sathe_dastrasi.pas' {frm_sathe_dastrasi},
  unt_DataM_dastrasi in 'unt_DataM_dastrasi.pas' {DataM_dastrasi: TDataModule},
  Unt_eslah_fishi in 'Unt_eslah_fishi.pas' {frm_eslah_fishi},
  unt_eslahe_pish_kharid in 'unt_eslahe_pish_kharid.pas' {frm_eslahe_pish_kharid},
  unt_eslahe_tozihe_forosh in 'unt_eslahe_tozihe_forosh.pas' {frm_eslahe_tozihe_forosh},
  unt_vrode_geymate_koli_jadid in 'unt_vrode_geymate_koli_jadid.pas' {frm_vrode_geymate_koli_jadid},
  unt_print_liste_geymat in 'unt_print_liste_geymat.pas' {frm_print_liste_geymat},
  unt_liste_geymat in 'unt_liste_geymat.pas' {frm_liste_geymat},
  Unt_DataModule_gozaresh_tarkibi in 'Unt_DataModule_gozaresh_tarkibi.pas' {DataModule_gozaresh_tarkibi: TDataModule},
  Untdmanbarexit in 'Untdmanbarexit.pas' {Dmanbarexite: TDataModule},
  Unt_anjirestan_jadid in 'Unt_anjirestan_jadid.pas' {Frm_anjirestan_jadid},
  Unt_mmoshakhasat_anjirestan in 'Unt_mmoshakhasat_anjirestan.pas' {Frm_mmoshakhasat_anjirestan},
  unt_add_hazine_anjirestan in 'unt_add_hazine_anjirestan.pas' {Frm_add_hazine_anjirestan},
  Unt_print_hazine_anjirestan in 'Unt_print_hazine_anjirestan.pas' {Frm_print_hazine_anjirestan},
  unt_show_hazine_anjirestan in 'unt_show_hazine_anjirestan.pas' {frm_show_hazine_anjirestan},
  Unt_print_hazine_anjirestan2 in 'Unt_print_hazine_anjirestan2.pas' {Frm_print_hazine_anjirestan2},
  unt_anjirestan_jamavari in 'unt_anjirestan_jamavari.pas' {frm_anjirestan_jamavari};

{\$R *.res}
var
  _lf: TextFile;
procedure _log(const s: string);
begin
  Append(_lf);
  WriteLn(_lf, s);
  Close(_lf);
end;


begin
  AssignFile(_lf, ExtractFilePath(ParamStr(0)) + 'debug.log');
  Rewrite(_lf); WriteLn(_lf, 'START'); Close(_lf);
  Application.Initialize;
  _log('Initialized');
  Application.Flags := Application.Flags + [AppNoExceptionMessages];
  Application.Title := 'Õ”«» œ«—';
  _log('Creating: Tfrm_main');
  try Application.CreateForm(Tfrm_main, frm_main); _log('  OK: Tfrm_main'); except on E: Exception do _log('  FAIL Tfrm_main: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_sleep');
  try Application.CreateForm(Tfrm_sleep, frm_sleep); _log('  OK: Tfrm_sleep'); except on E: Exception do _log('  FAIL Tfrm_sleep: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDmlistha');
  try Application.CreateForm(TDmlistha, Dmlistha); _log('  OK: TDmlistha'); except on E: Exception do _log('  FAIL TDmlistha: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_login');
  try Application.CreateForm(TFrm_login, Frm_login); _log('  OK: TFrm_login'); except on E: Exception do _log('  FAIL TFrm_login: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: T_taghvim');
  try Application.CreateForm(T_taghvim, _taghvim); _log('  OK: T_taghvim'); except on E: Exception do _log('  FAIL T_taghvim: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDataModule1');
  try Application.CreateForm(TDataModule1, DataModule1); _log('  OK: TDataModule1'); except on E: Exception do _log('  FAIL TDataModule1: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDataModule2');
  try Application.CreateForm(TDataModule2, DataModule2); _log('  OK: TDataModule2'); except on E: Exception do _log('  FAIL TDataModule2: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDmanbar');
  try Application.CreateForm(TDmanbar, Dmanbar); _log('  OK: TDmanbar'); except on E: Exception do _log('  FAIL TDmanbar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDatamarchive');
  try Application.CreateForm(TDatamarchive, Datamarchive); _log('  OK: TDatamarchive'); except on E: Exception do _log('  FAIL TDatamarchive: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDm_zayeat_marjoei');
  try Application.CreateForm(TDm_zayeat_marjoei, Dm_zayeat_marjoei); _log('  OK: TDm_zayeat_marjoei'); except on E: Exception do _log('  FAIL TDm_zayeat_marjoei: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDataM_final');
  try Application.CreateForm(TDataM_final, DataM_final); _log('  OK: TDataM_final'); except on E: Exception do _log('  FAIL TDataM_final: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDataM_final1');
  try Application.CreateForm(TDataM_final1, DataM_final1); _log('  OK: TDataM_final1'); except on E: Exception do _log('  FAIL TDataM_final1: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDataM_forosh');
  try Application.CreateForm(TDataM_forosh, DataM_forosh); _log('  OK: TDataM_forosh'); except on E: Exception do _log('  FAIL TDataM_forosh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDataModule_sod');
  try Application.CreateForm(TDataModule_sod, DataModule_sod); _log('  OK: TDataModule_sod'); except on E: Exception do _log('  FAIL TDataModule_sod: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDataM_sp');
  try Application.CreateForm(TDataM_sp, DataM_sp); _log('  OK: TDataM_sp'); except on E: Exception do _log('  FAIL TDataM_sp: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tdatam_sp_eslahe_forosh');
  try Application.CreateForm(Tdatam_sp_eslahe_forosh, datam_sp_eslahe_forosh); _log('  OK: Tdatam_sp_eslahe_forosh'); except on E: Exception do _log('  FAIL Tdatam_sp_eslahe_forosh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_anbarkol');
  try Application.CreateForm(TFrm_print_anbarkol, Frm_print_anbarkol); _log('  OK: TFrm_print_anbarkol'); except on E: Exception do _log('  FAIL TFrm_print_anbarkol: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_ajnas_foroshande');
  try Application.CreateForm(TFrm_print_ajnas_foroshande, Frm_print_ajnas_foroshande); _log('  OK: TFrm_print_ajnas_foroshande'); except on E: Exception do _log('  FAIL TFrm_print_ajnas_foroshande: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_foroshandegan_jens');
  try Application.CreateForm(TFrm_print_foroshandegan_jens, Frm_print_foroshandegan_jens); _log('  OK: TFrm_print_foroshandegan_jens'); except on E: Exception do _log('  FAIL TFrm_print_foroshandegan_jens: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_jens_kharidar');
  try Application.CreateForm(TFrm_print_jens_kharidar, Frm_print_jens_kharidar); _log('  OK: TFrm_print_jens_kharidar'); except on E: Exception do _log('  FAIL TFrm_print_jens_kharidar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_bedehi');
  try Application.CreateForm(TFrm_print_bedehi, Frm_print_bedehi); _log('  OK: TFrm_print_bedehi'); except on E: Exception do _log('  FAIL TFrm_print_bedehi: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_jens_inanbar');
  try Application.CreateForm(TFrm_print_jens_inanbar, Frm_print_jens_inanbar); _log('  OK: TFrm_print_jens_inanbar'); except on E: Exception do _log('  FAIL TFrm_print_jens_inanbar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_mohasebe_kharid');
  try Application.CreateForm(TFrm_print_mohasebe_kharid, Frm_print_mohasebe_kharid); _log('  OK: TFrm_print_mohasebe_kharid'); except on E: Exception do _log('  FAIL TFrm_print_mohasebe_kharid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_prinr_tasfie');
  try Application.CreateForm(TFrm_prinr_tasfie, Frm_prinr_tasfie); _log('  OK: TFrm_prinr_tasfie'); except on E: Exception do _log('  FAIL TFrm_prinr_tasfie: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_pint_factor_roz');
  try Application.CreateForm(Tfrm_pint_factor_roz, frm_pint_factor_roz); _log('  OK: Tfrm_pint_factor_roz'); except on E: Exception do _log('  FAIL Tfrm_pint_factor_roz: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_gozaresh_tarkibi');
  try Application.CreateForm(Tfrm_print_gozaresh_tarkibi, frm_print_gozaresh_tarkibi); _log('  OK: Tfrm_print_gozaresh_tarkibi'); except on E: Exception do _log('  FAIL Tfrm_print_gozaresh_tarkibi: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_gozaresh_tarkibi_kharidar');
  try Application.CreateForm(TFrm_print_gozaresh_tarkibi_kharidar, Frm_print_gozaresh_tarkibi_kharidar); _log('  OK: TFrm_print_gozaresh_tarkibi_kharidar'); except on E: Exception do _log('  FAIL TFrm_print_gozaresh_tarkibi_kharidar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_pish_factor');
  try Application.CreateForm(TFrm_print_pish_factor, Frm_print_pish_factor); _log('  OK: TFrm_print_pish_factor'); except on E: Exception do _log('  FAIL TFrm_print_pish_factor: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_check_pardakhti');
  try Application.CreateForm(TFrm_print_check_pardakhti, Frm_print_check_pardakhti); _log('  OK: TFrm_print_check_pardakhti'); except on E: Exception do _log('  FAIL TFrm_print_check_pardakhti: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_pint_factor_kol_roz');
  try Application.CreateForm(Tfrm_pint_factor_kol_roz, frm_pint_factor_kol_roz); _log('  OK: Tfrm_pint_factor_kol_roz'); except on E: Exception do _log('  FAIL Tfrm_pint_factor_kol_roz: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_bank2');
  try Application.CreateForm(TFrm_print_bank2, Frm_print_bank2); _log('  OK: TFrm_print_bank2'); except on E: Exception do _log('  FAIL TFrm_print_bank2: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_bank');
  try Application.CreateForm(Tfrm_print_bank, frm_print_bank); _log('  OK: Tfrm_print_bank'); except on E: Exception do _log('  FAIL Tfrm_print_bank: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_gozaresh_az_sandogh');
  try Application.CreateForm(Tfrm_print_gozaresh_az_sandogh, frm_print_gozaresh_az_sandogh); _log('  OK: Tfrm_print_gozaresh_az_sandogh'); except on E: Exception do _log('  FAIL Tfrm_print_gozaresh_az_sandogh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_amaliat_roz');
  try Application.CreateForm(Tfrm_print_amaliat_roz, frm_print_amaliat_roz); _log('  OK: Tfrm_print_amaliat_roz'); except on E: Exception do _log('  FAIL Tfrm_print_amaliat_roz: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_sefaresh');
  try Application.CreateForm(Tfrm_print_sefaresh, frm_print_sefaresh); _log('  OK: Tfrm_print_sefaresh'); except on E: Exception do _log('  FAIL Tfrm_print_sefaresh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_yaddasht');
  try Application.CreateForm(Tfrm_print_yaddasht, frm_print_yaddasht); _log('  OK: Tfrm_print_yaddasht'); except on E: Exception do _log('  FAIL Tfrm_print_yaddasht: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_moshakhasat');
  try Application.CreateForm(Tfrm_print_moshakhasat, frm_print_moshakhasat); _log('  OK: Tfrm_print_moshakhasat'); except on E: Exception do _log('  FAIL Tfrm_print_moshakhasat: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_temp_factore_forosh');
  try Application.CreateForm(Tfrm_print_temp_factore_forosh, frm_print_temp_factore_forosh); _log('  OK: Tfrm_print_temp_factore_forosh'); except on E: Exception do _log('  FAIL Tfrm_print_temp_factore_forosh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_factore_kharid');
  try Application.CreateForm(Tfrm_print_factore_kharid, frm_print_factore_kharid); _log('  OK: Tfrm_print_factore_kharid'); except on E: Exception do _log('  FAIL Tfrm_print_factore_kharid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_gozaresh_anbar');
  try Application.CreateForm(Tfrm_print_gozaresh_anbar, frm_print_gozaresh_anbar); _log('  OK: Tfrm_print_gozaresh_anbar'); except on E: Exception do _log('  FAIL Tfrm_print_gozaresh_anbar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_sosde_ajnas');
  try Application.CreateForm(Tfrm_print_sosde_ajnas, frm_print_sosde_ajnas); _log('  OK: Tfrm_print_sosde_ajnas'); except on E: Exception do _log('  FAIL Tfrm_print_sosde_ajnas: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_factore_kharid');
  try Application.CreateForm(Tfrm_factore_kharid, frm_factore_kharid); _log('  OK: Tfrm_factore_kharid'); except on E: Exception do _log('  FAIL Tfrm_factore_kharid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_factor');
  try Application.CreateForm(Tfrm_factor, frm_factor); _log('  OK: Tfrm_factor'); except on E: Exception do _log('  FAIL Tfrm_factor: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_factor_search');
  try Application.CreateForm(TFrm_factor_search, Frm_factor_search); _log('  OK: TFrm_factor_search'); except on E: Exception do _log('  FAIL TFrm_factor_search: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_chek_not_pas');
  try Application.CreateForm(Tfrm_chek_not_pas, frm_chek_not_pas); _log('  OK: Tfrm_chek_not_pas'); except on E: Exception do _log('  FAIL Tfrm_chek_not_pas: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_chek_factor');
  try Application.CreateForm(Tfrm_chek_factor, frm_chek_factor); _log('  OK: Tfrm_chek_factor'); except on E: Exception do _log('  FAIL Tfrm_chek_factor: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_factor_pardakhtha');
  try Application.CreateForm(Tfrm_factor_pardakhtha, frm_factor_pardakhtha); _log('  OK: Tfrm_factor_pardakhtha'); except on E: Exception do _log('  FAIL Tfrm_factor_pardakhtha: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_shakhs_bedehkar');
  try Application.CreateForm(Tfrm_shakhs_bedehkar, frm_shakhs_bedehkar); _log('  OK: Tfrm_shakhs_bedehkar'); except on E: Exception do _log('  FAIL Tfrm_shakhs_bedehkar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrmjens_kharid');
  try Application.CreateForm(Tfrmjens_kharid, frmjens_kharid); _log('  OK: Tfrmjens_kharid'); except on E: Exception do _log('  FAIL Tfrmjens_kharid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_forosh_property');
  try Application.CreateForm(Tfrm_forosh_property, frm_forosh_property); _log('  OK: Tfrm_forosh_property'); except on E: Exception do _log('  FAIL Tfrm_forosh_property: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_veiw_forosh_list');
  try Application.CreateForm(Tfrm_veiw_forosh_list, frm_veiw_forosh_list); _log('  OK: Tfrm_veiw_forosh_list'); except on E: Exception do _log('  FAIL Tfrm_veiw_forosh_list: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_bede_bestan');
  try Application.CreateForm(Tfrm_bede_bestan, frm_bede_bestan); _log('  OK: Tfrm_bede_bestan'); except on E: Exception do _log('  FAIL Tfrm_bede_bestan: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_list_pardakht_ha');
  try Application.CreateForm(Tfrm_list_pardakht_ha, frm_list_pardakht_ha); _log('  OK: Tfrm_list_pardakht_ha'); except on E: Exception do _log('  FAIL Tfrm_list_pardakht_ha: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrmaddanbar');
  try Application.CreateForm(Tfrmaddanbar, frmaddanbar); _log('  OK: Tfrmaddanbar'); except on E: Exception do _log('  FAIL Tfrmaddanbar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_viewanbar');
  try Application.CreateForm(Tfrm_viewanbar, frm_viewanbar); _log('  OK: Tfrm_viewanbar'); except on E: Exception do _log('  FAIL Tfrm_viewanbar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_edit_kharid_jens');
  try Application.CreateForm(TFrm_edit_kharid_jens, Frm_edit_kharid_jens); _log('  OK: TFrm_edit_kharid_jens'); except on E: Exception do _log('  FAIL TFrm_edit_kharid_jens: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_editgeymatjens');
  try Application.CreateForm(Tfrm_editgeymatjens, frm_editgeymatjens); _log('  OK: Tfrm_editgeymatjens'); except on E: Exception do _log('  FAIL Tfrm_editgeymatjens: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_listanbarforosh');
  try Application.CreateForm(TFrm_listanbarforosh, Frm_listanbarforosh); _log('  OK: TFrm_listanbarforosh'); except on E: Exception do _log('  FAIL TFrm_listanbarforosh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_jens_kharidar');
  try Application.CreateForm(TFrm_jens_kharidar, Frm_jens_kharidar); _log('  OK: TFrm_jens_kharidar'); except on E: Exception do _log('  FAIL TFrm_jens_kharidar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_kharidhaye_shakhs');
  try Application.CreateForm(Tfrm_kharidhaye_shakhs, frm_kharidhaye_shakhs); _log('  OK: Tfrm_kharidhaye_shakhs'); except on E: Exception do _log('  FAIL Tfrm_kharidhaye_shakhs: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_jens_foroshandeha');
  try Application.CreateForm(Tfrm_jens_foroshandeha, frm_jens_foroshandeha); _log('  OK: Tfrm_jens_foroshandeha'); except on E: Exception do _log('  FAIL Tfrm_jens_foroshandeha: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_foroshandegan_jens');
  try Application.CreateForm(TFrm_foroshandegan_jens, Frm_foroshandegan_jens); _log('  OK: TFrm_foroshandegan_jens'); except on E: Exception do _log('  FAIL TFrm_foroshandegan_jens: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_paskardancheck');
  try Application.CreateForm(TFrm_paskardancheck, Frm_paskardancheck); _log('  OK: TFrm_paskardancheck'); except on E: Exception do _log('  FAIL TFrm_paskardancheck: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_jadval_bedehkarha');
  try Application.CreateForm(TFrm_jadval_bedehkarha, Frm_jadval_bedehkarha); _log('  OK: TFrm_jadval_bedehkarha'); except on E: Exception do _log('  FAIL TFrm_jadval_bedehkarha: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_jadval_checkha');
  try Application.CreateForm(Tfrm_jadval_checkha, frm_jadval_checkha); _log('  OK: Tfrm_jadval_checkha'); except on E: Exception do _log('  FAIL Tfrm_jadval_checkha: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_jadval_checkhaye_pasnashode');
  try Application.CreateForm(TFrm_jadval_checkhaye_pasnashode, Frm_jadval_checkhaye_pasnashode); _log('  OK: TFrm_jadval_checkhaye_pasnashode'); except on E: Exception do _log('  FAIL TFrm_jadval_checkhaye_pasnashode: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_jedvalbedeh');
  try Application.CreateForm(TFrm_jedvalbedeh, Frm_jedvalbedeh); _log('  OK: TFrm_jedvalbedeh'); except on E: Exception do _log('  FAIL TFrm_jedvalbedeh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_pardakht_bedehi');
  try Application.CreateForm(TFrm_pardakht_bedehi, Frm_pardakht_bedehi); _log('  OK: TFrm_pardakht_bedehi'); except on E: Exception do _log('  FAIL TFrm_pardakht_bedehi: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_jadval_jensin_anbar');
  try Application.CreateForm(TFrm_jadval_jensin_anbar, Frm_jadval_jensin_anbar); _log('  OK: TFrm_jadval_jensin_anbar'); except on E: Exception do _log('  FAIL TFrm_jadval_jensin_anbar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_anbar_jadid');
  try Application.CreateForm(Tfrm_anbar_jadid, frm_anbar_jadid); _log('  OK: Tfrm_anbar_jadid'); except on E: Exception do _log('  FAIL Tfrm_anbar_jadid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_moshakhasat_anbarha');
  try Application.CreateForm(TFrm_moshakhasat_anbarha, Frm_moshakhasat_anbarha); _log('  OK: TFrm_moshakhasat_anbarha'); except on E: Exception do _log('  FAIL TFrm_moshakhasat_anbarha: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_mmoshakhasat_shakhs');
  try Application.CreateForm(TFrm_mmoshakhasat_shakhs, Frm_mmoshakhasat_shakhs); _log('  OK: TFrm_mmoshakhasat_shakhs'); except on E: Exception do _log('  FAIL TFrm_mmoshakhasat_shakhs: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_search');
  try Application.CreateForm(TFrm_search, Frm_search); _log('  OK: TFrm_search'); except on E: Exception do _log('  FAIL TFrm_search: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_shakhs_jadid');
  try Application.CreateForm(TFrm_shakhs_jadid, Frm_shakhs_jadid); _log('  OK: TFrm_shakhs_jadid'); except on E: Exception do _log('  FAIL TFrm_shakhs_jadid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_backup');
  try Application.CreateForm(TFrm_backup, Frm_backup); _log('  OK: TFrm_backup'); except on E: Exception do _log('  FAIL TFrm_backup: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_login_change');
  try Application.CreateForm(TFrm_login_change, Frm_login_change); _log('  OK: TFrm_login_change'); except on E: Exception do _log('  FAIL TFrm_login_change: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrmgetserial');
  try Application.CreateForm(Tfrmgetserial, frmgetserial); _log('  OK: Tfrmgetserial'); except on E: Exception do _log('  FAIL Tfrmgetserial: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_return_backup');
  try Application.CreateForm(TFrm_return_backup, Frm_return_backup); _log('  OK: TFrm_return_backup'); except on E: Exception do _log('  FAIL TFrm_return_backup: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_saljadid');
  try Application.CreateForm(TFrm_saljadid, Frm_saljadid); _log('  OK: TFrm_saljadid'); except on E: Exception do _log('  FAIL TFrm_saljadid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_factor_roz');
  try Application.CreateForm(Tfrm_factor_roz, frm_factor_roz); _log('  OK: Tfrm_factor_roz'); except on E: Exception do _log('  FAIL Tfrm_factor_roz: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_pardakht_shoma');
  try Application.CreateForm(TFrm_pardakht_shoma, Frm_pardakht_shoma); _log('  OK: TFrm_pardakht_shoma'); except on E: Exception do _log('  FAIL TFrm_pardakht_shoma: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_gozaresh_tarkibi');
  try Application.CreateForm(Tfrm_gozaresh_tarkibi, frm_gozaresh_tarkibi); _log('  OK: Tfrm_gozaresh_tarkibi'); except on E: Exception do _log('  FAIL Tfrm_gozaresh_tarkibi: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_gozaresh_tarkibi_mpshtari');
  try Application.CreateForm(TFrm_gozaresh_tarkibi_mpshtari, Frm_gozaresh_tarkibi_mpshtari); _log('  OK: TFrm_gozaresh_tarkibi_mpshtari'); except on E: Exception do _log('  FAIL TFrm_gozaresh_tarkibi_mpshtari: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_yaddasht_jadid');
  try Application.CreateForm(Tfrm_yaddasht_jadid, frm_yaddasht_jadid); _log('  OK: Tfrm_yaddasht_jadid'); except on E: Exception do _log('  FAIL Tfrm_yaddasht_jadid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_sefaresh_jadid');
  try Application.CreateForm(TFrm_sefaresh_jadid, Frm_sefaresh_jadid); _log('  OK: TFrm_sefaresh_jadid'); except on E: Exception do _log('  FAIL TFrm_sefaresh_jadid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_show_sefaresh');
  try Application.CreateForm(Tfrm_show_sefaresh, frm_show_sefaresh); _log('  OK: Tfrm_show_sefaresh'); except on E: Exception do _log('  FAIL Tfrm_show_sefaresh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_hazf_sefaresh');
  try Application.CreateForm(Tfrm_hazf_sefaresh, frm_hazf_sefaresh); _log('  OK: Tfrm_hazf_sefaresh'); except on E: Exception do _log('  FAIL Tfrm_hazf_sefaresh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_show_yaddasht');
  try Application.CreateForm(Tfrm_show_yaddasht, frm_show_yaddasht); _log('  OK: Tfrm_show_yaddasht'); except on E: Exception do _log('  FAIL Tfrm_show_yaddasht: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_hazf_yaddasht');
  try Application.CreateForm(TFrm_hazf_yaddasht, Frm_hazf_yaddasht); _log('  OK: TFrm_hazf_yaddasht'); except on E: Exception do _log('  FAIL TFrm_hazf_yaddasht: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_pish_forosh');
  try Application.CreateForm(TFrm_pish_forosh, Frm_pish_forosh); _log('  OK: TFrm_pish_forosh'); except on E: Exception do _log('  FAIL TFrm_pish_forosh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_add_bank');
  try Application.CreateForm(Tfrm_add_bank, frm_add_bank); _log('  OK: Tfrm_add_bank'); except on E: Exception do _log('  FAIL Tfrm_add_bank: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_moshkhasat_bank');
  try Application.CreateForm(Tfrm_moshkhasat_bank, frm_moshkhasat_bank); _log('  OK: Tfrm_moshkhasat_bank'); except on E: Exception do _log('  FAIL Tfrm_moshkhasat_bank: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_daste_check_jadid');
  try Application.CreateForm(Tfrm_daste_check_jadid, frm_daste_check_jadid); _log('  OK: Tfrm_daste_check_jadid'); except on E: Exception do _log('  FAIL Tfrm_daste_check_jadid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_entekhab_check');
  try Application.CreateForm(Tfrm_entekhab_check, frm_entekhab_check); _log('  OK: Tfrm_entekhab_check'); except on E: Exception do _log('  FAIL Tfrm_entekhab_check: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_pish_kharid');
  try Application.CreateForm(Tfrm_pish_kharid, frm_pish_kharid); _log('  OK: Tfrm_pish_kharid'); except on E: Exception do _log('  FAIL Tfrm_pish_kharid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_add_jens_to_pishkharid');
  try Application.CreateForm(TFrm_add_jens_to_pishkharid, Frm_add_jens_to_pishkharid); _log('  OK: TFrm_add_jens_to_pishkharid'); except on E: Exception do _log('  FAIL TFrm_add_jens_to_pishkharid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_check_pardakhti_shoma');
  try Application.CreateForm(Tfrm_check_pardakhti_shoma, frm_check_pardakhti_shoma); _log('  OK: Tfrm_check_pardakhti_shoma'); except on E: Exception do _log('  FAIL Tfrm_check_pardakhti_shoma: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_add_vahed');
  try Application.CreateForm(TFrm_add_vahed, Frm_add_vahed); _log('  OK: TFrm_add_vahed'); except on E: Exception do _log('  FAIL TFrm_add_vahed: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslah_forosh');
  try Application.CreateForm(Tfrm_eslah_forosh, frm_eslah_forosh); _log('  OK: Tfrm_eslah_forosh'); except on E: Exception do _log('  FAIL Tfrm_eslah_forosh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_elsah');
  try Application.CreateForm(Tfrm_elsah, frm_elsah); _log('  OK: Tfrm_elsah'); except on E: Exception do _log('  FAIL Tfrm_elsah: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslah_new_value');
  try Application.CreateForm(Tfrm_eslah_new_value, frm_eslah_new_value); _log('  OK: Tfrm_eslah_new_value'); except on E: Exception do _log('  FAIL Tfrm_eslah_new_value: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_auto_backup');
  try Application.CreateForm(TFrm_auto_backup, Frm_auto_backup); _log('  OK: TFrm_auto_backup'); except on E: Exception do _log('  FAIL TFrm_auto_backup: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_sandog_jadid');
  try Application.CreateForm(TFrm_sandog_jadid, Frm_sandog_jadid); _log('  OK: TFrm_sandog_jadid'); except on E: Exception do _log('  FAIL TFrm_sandog_jadid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_gozaresh_az_sandog');
  try Application.CreateForm(TFrm_gozaresh_az_sandog, Frm_gozaresh_az_sandog); _log('  OK: TFrm_gozaresh_az_sandog'); except on E: Exception do _log('  FAIL TFrm_gozaresh_az_sandog: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_khorojha_az_sandog');
  try Application.CreateForm(TFrm_khorojha_az_sandog, Frm_khorojha_az_sandog); _log('  OK: TFrm_khorojha_az_sandog'); except on E: Exception do _log('  FAIL TFrm_khorojha_az_sandog: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_dabare');
  try Application.CreateForm(Tfrm_dabare, frm_dabare); _log('  OK: Tfrm_dabare'); except on E: Exception do _log('  FAIL Tfrm_dabare: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_entekhab_check_baraye_forosh');
  try Application.CreateForm(TFrm_entekhab_check_baraye_forosh, Frm_entekhab_check_baraye_forosh); _log('  OK: TFrm_entekhab_check_baraye_forosh'); except on E: Exception do _log('  FAIL TFrm_entekhab_check_baraye_forosh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_forosh_checkha');
  try Application.CreateForm(Tfrm_eslahe_forosh_checkha, frm_eslahe_forosh_checkha); _log('  OK: Tfrm_eslahe_forosh_checkha'); except on E: Exception do _log('  FAIL Tfrm_eslahe_forosh_checkha: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_forosh_naghd');
  try Application.CreateForm(Tfrm_eslahe_forosh_naghd, frm_eslahe_forosh_naghd); _log('  OK: Tfrm_eslahe_forosh_naghd'); except on E: Exception do _log('  FAIL Tfrm_eslahe_forosh_naghd: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_forosh_hazf');
  try Application.CreateForm(Tfrm_eslahe_forosh_hazf, frm_eslahe_forosh_hazf); _log('  OK: Tfrm_eslahe_forosh_hazf'); except on E: Exception do _log('  FAIL Tfrm_eslahe_forosh_hazf: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslah_forosh_add_jens');
  try Application.CreateForm(Tfrm_eslah_forosh_add_jens, frm_eslah_forosh_add_jens); _log('  OK: Tfrm_eslah_forosh_add_jens'); except on E: Exception do _log('  FAIL Tfrm_eslah_forosh_add_jens: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslah_sal');
  try Application.CreateForm(Tfrm_eslah_sal, frm_eslah_sal); _log('  OK: Tfrm_eslah_sal'); except on E: Exception do _log('  FAIL Tfrm_eslah_sal: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslah_vahed');
  try Application.CreateForm(Tfrm_eslah_vahed, frm_eslah_vahed); _log('  OK: Tfrm_eslah_vahed'); except on E: Exception do _log('  FAIL Tfrm_eslah_vahed: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslah_vahed_jens_anbar');
  try Application.CreateForm(Tfrm_eslah_vahed_jens_anbar, frm_eslah_vahed_jens_anbar); _log('  OK: Tfrm_eslah_vahed_jens_anbar'); except on E: Exception do _log('  FAIL Tfrm_eslah_vahed_jens_anbar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_daste_checkha');
  try Application.CreateForm(Tfrm_eslahe_daste_checkha, frm_eslahe_daste_checkha); _log('  OK: Tfrm_eslahe_daste_checkha'); except on E: Exception do _log('  FAIL Tfrm_eslahe_daste_checkha: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslah_pardakhthaye_kharidar');
  try Application.CreateForm(Tfrm_eslah_pardakhthaye_kharidar, frm_eslah_pardakhthaye_kharidar); _log('  OK: Tfrm_eslah_pardakhthaye_kharidar'); except on E: Exception do _log('  FAIL Tfrm_eslah_pardakhthaye_kharidar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslah_pardakhtha_be_foroshnde');
  try Application.CreateForm(Tfrm_eslah_pardakhtha_be_foroshnde, frm_eslah_pardakhtha_be_foroshnde); _log('  OK: Tfrm_eslah_pardakhtha_be_foroshnde'); except on E: Exception do _log('  FAIL Tfrm_eslah_pardakhtha_be_foroshnde: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslah_kharid');
  try Application.CreateForm(Tfrm_eslah_kharid, frm_eslah_kharid); _log('  OK: Tfrm_eslah_kharid'); except on E: Exception do _log('  FAIL Tfrm_eslah_kharid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslah_kharid_add_jens');
  try Application.CreateForm(Tfrm_eslah_kharid_add_jens, frm_eslah_kharid_add_jens); _log('  OK: Tfrm_eslah_kharid_add_jens'); except on E: Exception do _log('  FAIL Tfrm_eslah_kharid_add_jens: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_kharid_checkha');
  try Application.CreateForm(Tfrm_eslahe_kharid_checkha, frm_eslahe_kharid_checkha); _log('  OK: Tfrm_eslahe_kharid_checkha'); except on E: Exception do _log('  FAIL Tfrm_eslahe_kharid_checkha: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_kharid_hazf');
  try Application.CreateForm(Tfrm_eslahe_kharid_hazf, frm_eslahe_kharid_hazf); _log('  OK: Tfrm_eslahe_kharid_hazf'); except on E: Exception do _log('  FAIL Tfrm_eslahe_kharid_hazf: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_kharid_naghd');
  try Application.CreateForm(Tfrm_eslahe_kharid_naghd, frm_eslahe_kharid_naghd); _log('  OK: Tfrm_eslahe_kharid_naghd'); except on E: Exception do _log('  FAIL Tfrm_eslahe_kharid_naghd: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslah_kharid_tedad');
  try Application.CreateForm(Tfrm_eslah_kharid_tedad, frm_eslah_kharid_tedad); _log('  OK: Tfrm_eslah_kharid_tedad'); except on E: Exception do _log('  FAIL Tfrm_eslah_kharid_tedad: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_add_bank1');
  try Application.CreateForm(Tfrm_add_bank1, frm_add_bank1); _log('  OK: Tfrm_add_bank1'); except on E: Exception do _log('  FAIL Tfrm_add_bank1: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslah_bank');
  try Application.CreateForm(Tfrm_eslah_bank, frm_eslah_bank); _log('  OK: Tfrm_eslah_bank'); except on E: Exception do _log('  FAIL Tfrm_eslah_bank: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_search_bank');
  try Application.CreateForm(TFrm_search_bank, Frm_search_bank); _log('  OK: TFrm_search_bank'); except on E: Exception do _log('  FAIL TFrm_search_bank: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_amaliate_roz');
  try Application.CreateForm(Tfrm_amaliate_roz, frm_amaliate_roz); _log('  OK: Tfrm_amaliate_roz'); except on E: Exception do _log('  FAIL Tfrm_amaliate_roz: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_moshakhasat');
  try Application.CreateForm(Tfrm_moshakhasat, frm_moshakhasat); _log('  OK: Tfrm_moshakhasat'); except on E: Exception do _log('  FAIL Tfrm_moshakhasat: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_show_jens_baraye_entekhab_kharid');
  try Application.CreateForm(Tfrm_show_jens_baraye_entekhab_kharid, frm_show_jens_baraye_entekhab_kharid); _log('  OK: Tfrm_show_jens_baraye_entekhab_kharid'); except on E: Exception do _log('  FAIL Tfrm_show_jens_baraye_entekhab_kharid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_takhfife_forosh');
  try Application.CreateForm(Tfrm_takhfife_forosh, frm_takhfife_forosh); _log('  OK: Tfrm_takhfife_forosh'); except on E: Exception do _log('  FAIL Tfrm_takhfife_forosh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_vrode_geymate_jadid');
  try Application.CreateForm(Tfrm_vrode_geymate_jadid, frm_vrode_geymate_jadid); _log('  OK: Tfrm_vrode_geymate_jadid'); except on E: Exception do _log('  FAIL Tfrm_vrode_geymate_jadid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_entekhabe_noe_virayesh_geymat');
  try Application.CreateForm(Tfrm_entekhabe_noe_virayesh_geymat, frm_entekhabe_noe_virayesh_geymat); _log('  OK: Tfrm_entekhabe_noe_virayesh_geymat'); except on E: Exception do _log('  FAIL Tfrm_entekhabe_noe_virayesh_geymat: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_entekhbe_sherkat');
  try Application.CreateForm(Tfrm_entekhbe_sherkat, frm_entekhbe_sherkat); _log('  OK: Tfrm_entekhbe_sherkat'); except on E: Exception do _log('  FAIL Tfrm_entekhbe_sherkat: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_emale_darsadie_geymat_roye_hame');
  try Application.CreateForm(Tfrm_emale_darsadie_geymat_roye_hame, frm_emale_darsadie_geymat_roye_hame); _log('  OK: Tfrm_emale_darsadie_geymat_roye_hame'); except on E: Exception do _log('  FAIL Tfrm_emale_darsadie_geymat_roye_hame: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_show_tozihate_geymat');
  try Application.CreateForm(Tfrm_show_tozihate_geymat, frm_show_tozihate_geymat); _log('  OK: Tfrm_show_tozihate_geymat'); except on E: Exception do _log('  FAIL Tfrm_show_tozihate_geymat: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_vorode_geymate_foroshe_dasi');
  try Application.CreateForm(Tfrm_vorode_geymate_foroshe_dasi, frm_vorode_geymate_foroshe_dasi); _log('  OK: Tfrm_vorode_geymate_foroshe_dasi'); except on E: Exception do _log('  FAIL Tfrm_vorode_geymate_foroshe_dasi: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_sode_foroshe_ajnas');
  try Application.CreateForm(Tfrm_sode_foroshe_ajnas, frm_sode_foroshe_ajnas); _log('  OK: Tfrm_sode_foroshe_ajnas'); except on E: Exception do _log('  FAIL Tfrm_sode_foroshe_ajnas: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_entekhabe_kharidar');
  try Application.CreateForm(Tfrm_entekhabe_kharidar, frm_entekhabe_kharidar); _log('  OK: Tfrm_entekhabe_kharidar'); except on E: Exception do _log('  FAIL Tfrm_entekhabe_kharidar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_entekhab_foroshande');
  try Application.CreateForm(Tfrm_entekhab_foroshande, frm_entekhab_foroshande); _log('  OK: Tfrm_entekhab_foroshande'); except on E: Exception do _log('  FAIL Tfrm_entekhab_foroshande: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_daste_check_jadid2');
  try Application.CreateForm(Tfrm_daste_check_jadid2, frm_daste_check_jadid2); _log('  OK: Tfrm_daste_check_jadid2'); except on E: Exception do _log('  FAIL Tfrm_daste_check_jadid2: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_vorode_jense_motefarege');
  try Application.CreateForm(Tfrm_vorode_jense_motefarege, frm_vorode_jense_motefarege); _log('  OK: Tfrm_vorode_jense_motefarege'); except on E: Exception do _log('  FAIL Tfrm_vorode_jense_motefarege: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_jabejaei_first');
  try Application.CreateForm(Tfrm_jabejaei_first, frm_jabejaei_first); _log('  OK: Tfrm_jabejaei_first'); except on E: Exception do _log('  FAIL Tfrm_jabejaei_first: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_jabejaei_second');
  try Application.CreateForm(Tfrm_jabejaei_second, frm_jabejaei_second); _log('  OK: Tfrm_jabejaei_second'); except on E: Exception do _log('  FAIL Tfrm_jabejaei_second: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_ajnase_makane_magsad');
  try Application.CreateForm(Tfrm_ajnase_makane_magsad, frm_ajnase_makane_magsad); _log('  OK: Tfrm_ajnase_makane_magsad'); except on E: Exception do _log('  FAIL Tfrm_ajnase_makane_magsad: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_show_tozihate_jense_anbar');
  try Application.CreateForm(Tfrm_show_tozihate_jense_anbar, frm_show_tozihate_jense_anbar); _log('  OK: Tfrm_show_tozihate_jense_anbar'); except on E: Exception do _log('  FAIL Tfrm_show_tozihate_jense_anbar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_hazfe_jans_az_Anbar');
  try Application.CreateForm(Tfrm_hazfe_jans_az_Anbar, frm_hazfe_jans_az_Anbar); _log('  OK: Tfrm_hazfe_jans_az_Anbar'); except on E: Exception do _log('  FAIL Tfrm_hazfe_jans_az_Anbar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_menoye_mavarede_jadid');
  try Application.CreateForm(Tfrm_menoye_mavarede_jadid, frm_menoye_mavarede_jadid); _log('  OK: Tfrm_menoye_mavarede_jadid'); except on E: Exception do _log('  FAIL Tfrm_menoye_mavarede_jadid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_bedehi_kharidaran');
  try Application.CreateForm(Tfrm_eslahe_bedehi_kharidaran, frm_eslahe_bedehi_kharidaran); _log('  OK: Tfrm_eslahe_bedehi_kharidaran'); except on E: Exception do _log('  FAIL Tfrm_eslahe_bedehi_kharidaran: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_bedehi_foroshandegan');
  try Application.CreateForm(Tfrm_eslahe_bedehi_foroshandegan, frm_eslahe_bedehi_foroshandegan); _log('  OK: Tfrm_eslahe_bedehi_foroshandegan'); except on E: Exception do _log('  FAIL Tfrm_eslahe_bedehi_foroshandegan: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_joziate_eslahe_bedehe_kharidar');
  try Application.CreateForm(Tfrm_joziate_eslahe_bedehe_kharidar, frm_joziate_eslahe_bedehe_kharidar); _log('  OK: Tfrm_joziate_eslahe_bedehe_kharidar'); except on E: Exception do _log('  FAIL Tfrm_joziate_eslahe_bedehe_kharidar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_joziate_eslahe_bedehe_foroshande');
  try Application.CreateForm(Tfrm_joziate_eslahe_bedehe_foroshande, frm_joziate_eslahe_bedehe_foroshande); _log('  OK: Tfrm_joziate_eslahe_bedehe_foroshande'); except on E: Exception do _log('  FAIL Tfrm_joziate_eslahe_bedehe_foroshande: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_gozaresh_az_vorodi_khoroji_anbar');
  try Application.CreateForm(Tfrm_gozaresh_az_vorodi_khoroji_anbar, frm_gozaresh_az_vorodi_khoroji_anbar); _log('  OK: Tfrm_gozaresh_az_vorodi_khoroji_anbar'); except on E: Exception do _log('  FAIL Tfrm_gozaresh_az_vorodi_khoroji_anbar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_hazfe_gozaresh_anbar');
  try Application.CreateForm(Tfrm_hazfe_gozaresh_anbar, frm_hazfe_gozaresh_anbar); _log('  OK: Tfrm_hazfe_gozaresh_anbar'); except on E: Exception do _log('  FAIL Tfrm_hazfe_gozaresh_anbar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_akharin_amaliate_ejra');
  try Application.CreateForm(Tfrm_akharin_amaliate_ejra, frm_akharin_amaliate_ejra); _log('  OK: Tfrm_akharin_amaliate_ejra'); except on E: Exception do _log('  FAIL Tfrm_akharin_amaliate_ejra: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDm_sp_backup');
  try Application.CreateForm(TDm_sp_backup, Dm_sp_backup); _log('  OK: TDm_sp_backup'); except on E: Exception do _log('  FAIL TDm_sp_backup: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_keraye_kharid');
  try Application.CreateForm(Tfrm_eslahe_keraye_kharid, frm_eslahe_keraye_kharid); _log('  OK: Tfrm_eslahe_keraye_kharid'); except on E: Exception do _log('  FAIL Tfrm_eslahe_keraye_kharid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_forosh_takhif');
  try Application.CreateForm(Tfrm_eslahe_forosh_takhif, frm_eslahe_forosh_takhif); _log('  OK: Tfrm_eslahe_forosh_takhif'); except on E: Exception do _log('  FAIL Tfrm_eslahe_forosh_takhif: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_jens');
  try Application.CreateForm(Tfrm_eslahe_jens, frm_eslahe_jens); _log('  OK: Tfrm_eslahe_jens'); except on E: Exception do _log('  FAIL Tfrm_eslahe_jens: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_anbarhaye_havie_jens');
  try Application.CreateForm(Tfrm_anbarhaye_havie_jens, frm_anbarhaye_havie_jens); _log('  OK: Tfrm_anbarhaye_havie_jens'); except on E: Exception do _log('  FAIL Tfrm_anbarhaye_havie_jens: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_sabte_marjo_zayeat');
  try Application.CreateForm(Tfrm_sabte_marjo_zayeat, frm_sabte_marjo_zayeat); _log('  OK: Tfrm_sabte_marjo_zayeat'); except on E: Exception do _log('  FAIL Tfrm_sabte_marjo_zayeat: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_factore_kharid_zayeat');
  try Application.CreateForm(Tfrm_print_factore_kharid_zayeat, frm_print_factore_kharid_zayeat); _log('  OK: Tfrm_print_factore_kharid_zayeat'); except on E: Exception do _log('  FAIL Tfrm_print_factore_kharid_zayeat: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_zayeat');
  try Application.CreateForm(Tfrm_eslahe_zayeat, frm_eslahe_zayeat); _log('  OK: Tfrm_eslahe_zayeat'); except on E: Exception do _log('  FAIL Tfrm_eslahe_zayeat: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_factore_kharid_marjoei');
  try Application.CreateForm(Tfrm_print_factore_kharid_marjoei, frm_print_factore_kharid_marjoei); _log('  OK: Tfrm_print_factore_kharid_marjoei'); except on E: Exception do _log('  FAIL Tfrm_print_factore_kharid_marjoei: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_marjoei');
  try Application.CreateForm(Tfrm_eslahe_marjoei, frm_eslahe_marjoei); _log('  OK: Tfrm_eslahe_marjoei'); except on E: Exception do _log('  FAIL Tfrm_eslahe_marjoei: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_tozihat');
  try Application.CreateForm(Tfrm_tozihat, frm_tozihat); _log('  OK: Tfrm_tozihat'); except on E: Exception do _log('  FAIL Tfrm_tozihat: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_fo2');
  try Application.CreateForm(TFrm_print_fo2, Frm_print_fo2); _log('  OK: TFrm_print_fo2'); except on E: Exception do _log('  FAIL TFrm_print_fo2: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_search_inkharid');
  try Application.CreateForm(TFrm_search_inkharid, Frm_search_inkharid); _log('  OK: TFrm_search_inkharid'); except on E: Exception do _log('  FAIL TFrm_search_inkharid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_taraze_mali');
  try Application.CreateForm(Tfrm_taraze_mali, frm_taraze_mali); _log('  OK: Tfrm_taraze_mali'); except on E: Exception do _log('  FAIL Tfrm_taraze_mali: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDataM_hazineha');
  try Application.CreateForm(TDataM_hazineha, DataM_hazineha); _log('  OK: TDataM_hazineha'); except on E: Exception do _log('  FAIL TDataM_hazineha: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_onvane_hazineha');
  try Application.CreateForm(Tfrm_onvane_hazineha, frm_onvane_hazineha); _log('  OK: Tfrm_onvane_hazineha'); except on E: Exception do _log('  FAIL Tfrm_onvane_hazineha: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_sabte_hazine');
  try Application.CreateForm(Tfrm_sabte_hazine, frm_sabte_hazine); _log('  OK: Tfrm_sabte_hazine'); except on E: Exception do _log('  FAIL Tfrm_sabte_hazine: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_show_hazineha');
  try Application.CreateForm(Tfrm_show_hazineha, frm_show_hazineha); _log('  OK: Tfrm_show_hazineha'); except on E: Exception do _log('  FAIL Tfrm_show_hazineha: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_shoe_hazine_onvan');
  try Application.CreateForm(Tfrm_shoe_hazine_onvan, frm_shoe_hazine_onvan); _log('  OK: Tfrm_shoe_hazine_onvan'); except on E: Exception do _log('  FAIL Tfrm_shoe_hazine_onvan: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_rahnemaye_mianbor');
  try Application.CreateForm(Tfrm_rahnemaye_mianbor, frm_rahnemaye_mianbor); _log('  OK: Tfrm_rahnemaye_mianbor'); except on E: Exception do _log('  FAIL Tfrm_rahnemaye_mianbor: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDataM_joziate_taraz');
  try Application.CreateForm(TDataM_joziate_taraz, DataM_joziate_taraz); _log('  OK: TDataM_joziate_taraz'); except on E: Exception do _log('  FAIL TDataM_joziate_taraz: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_joziate_bank');
  try Application.CreateForm(Tfrm_joziate_bank, frm_joziate_bank); _log('  OK: Tfrm_joziate_bank'); except on E: Exception do _log('  FAIL Tfrm_joziate_bank: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_joziate_sandog');
  try Application.CreateForm(Tfrm_joziate_sandog, frm_joziate_sandog); _log('  OK: Tfrm_joziate_sandog'); except on E: Exception do _log('  FAIL Tfrm_joziate_sandog: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_joziate_hazine');
  try Application.CreateForm(Tfrm_joziate_hazine, frm_joziate_hazine); _log('  OK: Tfrm_joziate_hazine'); except on E: Exception do _log('  FAIL Tfrm_joziate_hazine: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_variz_be_sarmaye');
  try Application.CreateForm(Tfrm_variz_be_sarmaye, frm_variz_be_sarmaye); _log('  OK: Tfrm_variz_be_sarmaye'); except on E: Exception do _log('  FAIL Tfrm_variz_be_sarmaye: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_joziate_makan');
  try Application.CreateForm(Tfrm_joziate_makan, frm_joziate_makan); _log('  OK: Tfrm_joziate_makan'); except on E: Exception do _log('  FAIL Tfrm_joziate_makan: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_ajnase_vorodi_be_eftetahie');
  try Application.CreateForm(Tfrm_ajnase_vorodi_be_eftetahie, frm_ajnase_vorodi_be_eftetahie); _log('  OK: Tfrm_ajnase_vorodi_be_eftetahie'); except on E: Exception do _log('  FAIL Tfrm_ajnase_vorodi_be_eftetahie: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_forosh_fishi');
  try Application.CreateForm(Tfrm_forosh_fishi, frm_forosh_fishi); _log('  OK: Tfrm_forosh_fishi'); except on E: Exception do _log('  FAIL Tfrm_forosh_fishi: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_fo');
  try Application.CreateForm(TFrm_print_fo, Frm_print_fo); _log('  OK: TFrm_print_fo'); except on E: Exception do _log('  FAIL TFrm_print_fo: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_tedad');
  try Application.CreateForm(Tfrm_tedad, frm_tedad); _log('  OK: Tfrm_tedad'); except on E: Exception do _log('  FAIL Tfrm_tedad: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_geymate_kharide_jens');
  try Application.CreateForm(Tfrm_eslahe_geymate_kharide_jens, frm_eslahe_geymate_kharide_jens); _log('  OK: Tfrm_eslahe_geymate_kharide_jens'); except on E: Exception do _log('  FAIL Tfrm_eslahe_geymate_kharide_jens: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_karbar');
  try Application.CreateForm(Tfrm_karbar, frm_karbar); _log('  OK: Tfrm_karbar'); except on E: Exception do _log('  FAIL Tfrm_karbar: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_sathe_dastrasi');
  try Application.CreateForm(Tfrm_sathe_dastrasi, frm_sathe_dastrasi); _log('  OK: Tfrm_sathe_dastrasi'); except on E: Exception do _log('  FAIL Tfrm_sathe_dastrasi: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDataM_dastrasi');
  try Application.CreateForm(TDataM_dastrasi, DataM_dastrasi); _log('  OK: TDataM_dastrasi'); except on E: Exception do _log('  FAIL TDataM_dastrasi: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslah_fishi');
  try Application.CreateForm(Tfrm_eslah_fishi, frm_eslah_fishi); _log('  OK: Tfrm_eslah_fishi'); except on E: Exception do _log('  FAIL Tfrm_eslah_fishi: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_pish_kharid');
  try Application.CreateForm(Tfrm_eslahe_pish_kharid, frm_eslahe_pish_kharid); _log('  OK: Tfrm_eslahe_pish_kharid'); except on E: Exception do _log('  FAIL Tfrm_eslahe_pish_kharid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_eslahe_tozihe_forosh');
  try Application.CreateForm(Tfrm_eslahe_tozihe_forosh, frm_eslahe_tozihe_forosh); _log('  OK: Tfrm_eslahe_tozihe_forosh'); except on E: Exception do _log('  FAIL Tfrm_eslahe_tozihe_forosh: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_vrode_geymate_koli_jadid');
  try Application.CreateForm(Tfrm_vrode_geymate_koli_jadid, frm_vrode_geymate_koli_jadid); _log('  OK: Tfrm_vrode_geymate_koli_jadid'); except on E: Exception do _log('  FAIL Tfrm_vrode_geymate_koli_jadid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_print_liste_geymat');
  try Application.CreateForm(Tfrm_print_liste_geymat, frm_print_liste_geymat); _log('  OK: Tfrm_print_liste_geymat'); except on E: Exception do _log('  FAIL Tfrm_print_liste_geymat: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_liste_geymat');
  try Application.CreateForm(Tfrm_liste_geymat, frm_liste_geymat); _log('  OK: Tfrm_liste_geymat'); except on E: Exception do _log('  FAIL Tfrm_liste_geymat: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDataModule_gozaresh_tarkibi');
  try Application.CreateForm(TDataModule_gozaresh_tarkibi, DataModule_gozaresh_tarkibi); _log('  OK: TDataModule_gozaresh_tarkibi'); except on E: Exception do _log('  FAIL TDataModule_gozaresh_tarkibi: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TDmanbarexite');
  try Application.CreateForm(TDmanbarexite, Dmanbarexite); _log('  OK: TDmanbarexite'); except on E: Exception do _log('  FAIL TDmanbarexite: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_anjirestan_jadid');
  try Application.CreateForm(TFrm_anjirestan_jadid, Frm_anjirestan_jadid); _log('  OK: TFrm_anjirestan_jadid'); except on E: Exception do _log('  FAIL TFrm_anjirestan_jadid: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_mmoshakhasat_anjirestan');
  try Application.CreateForm(TFrm_mmoshakhasat_anjirestan, Frm_mmoshakhasat_anjirestan); _log('  OK: TFrm_mmoshakhasat_anjirestan'); except on E: Exception do _log('  FAIL TFrm_mmoshakhasat_anjirestan: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_add_hazine_anjirestan');
  try Application.CreateForm(TFrm_add_hazine_anjirestan, Frm_add_hazine_anjirestan); _log('  OK: TFrm_add_hazine_anjirestan'); except on E: Exception do _log('  FAIL TFrm_add_hazine_anjirestan: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_hazine_anjirestan');
  try Application.CreateForm(TFrm_print_hazine_anjirestan, Frm_print_hazine_anjirestan); _log('  OK: TFrm_print_hazine_anjirestan'); except on E: Exception do _log('  FAIL TFrm_print_hazine_anjirestan: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_show_hazine_anjirestan');
  try Application.CreateForm(Tfrm_show_hazine_anjirestan, frm_show_hazine_anjirestan); _log('  OK: Tfrm_show_hazine_anjirestan'); except on E: Exception do _log('  FAIL Tfrm_show_hazine_anjirestan: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: TFrm_print_hazine_anjirestan2');
  try Application.CreateForm(TFrm_print_hazine_anjirestan2, Frm_print_hazine_anjirestan2); _log('  OK: TFrm_print_hazine_anjirestan2'); except on E: Exception do _log('  FAIL TFrm_print_hazine_anjirestan2: ' + E.ClassName + ': ' + E.Message); end;
  _log('Creating: Tfrm_anjirestan_jamavari');
  try Application.CreateForm(Tfrm_anjirestan_jamavari, frm_anjirestan_jamavari); _log('  OK: Tfrm_anjirestan_jamavari'); except on E: Exception do _log('  FAIL Tfrm_anjirestan_jamavari: ' + E.ClassName + ': ' + E.Message); end;
  _log('MainForm=' + BoolToStr(Application.MainForm <> nil, True));
  Application.Flags := Application.Flags - [AppNoExceptionMessages];
  _log('Starting Run');
  Application.Run;
  _log('Exited');
end.
