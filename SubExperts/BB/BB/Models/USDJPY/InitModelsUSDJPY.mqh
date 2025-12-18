#include "ModelsUSDJPY.mqh"


void CreatModelBB_USDJPY(CArrayObj* _arrayGBM,CArrayObj* _arrayRF,CArrayObj* _arrayXGB)
{
//   CArrayObj* currentArrayModels;
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_001_13));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_001_14));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_001_15));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_001_16));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_001_17));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_001_18));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_001_19));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_001_20));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_001_21));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_001_22));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_001_23));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_001_24));
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_002_7));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_002_8));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_002_9));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_002_10));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_002_11));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_002_12));
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_003_13));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_003_14));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_003_15));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_003_16));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_003_17));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_003_18));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_003_19));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_003_20));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_003_21));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_003_22));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_003_23));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_003_24));
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_004_13));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_004_14));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_004_15));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_004_16));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_004_17));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_004_18));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_004_19));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_004_20));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_004_21));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_004_22));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_004_23));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_004_24));
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_005_13));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_005_14));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_005_15));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_005_16));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_005_17));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_005_18));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_005_19));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_005_20));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_005_21));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_005_22));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_005_23));
//   currentArrayModels.Add(new CGBM(BB_USDJPY_GBM_005_24));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_001_1));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_001_2));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_001_3));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_001_4));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_001_5));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_001_6));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_001_7));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_001_8));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_001_9));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_001_10));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_001_11));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_001_12));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_002_1));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_002_2));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_002_3));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_002_4));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_002_5));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_002_6));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_003_1));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_003_2));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_003_3));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_003_4));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_003_5));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_003_6));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_003_7));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_003_8));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_003_9));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_003_10));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_003_11));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_003_12));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_004_1));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_004_2));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_004_3));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_004_4));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_004_5));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_004_6));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_004_7));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_004_8));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_004_9));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_004_10));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_004_11));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_004_12));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_005_1));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_005_2));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_005_3));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_005_4));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_005_5));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_005_6));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_005_7));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_005_8));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_005_9));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_005_10));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_005_11));
//   currentArrayModels.Add(new CRF(BB_USDJPY_RF_005_12));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_001_25));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_001_26));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_001_27));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_001_28));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_001_29));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_001_30));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_001_31));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_001_32));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_001_33));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_001_34));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_001_35));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_001_36));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_002_13));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_002_14));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_002_15));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_002_16));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_002_17));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_002_18));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_003_25));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_003_26));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_003_27));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_003_28));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_003_29));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_003_30));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_004_25));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_004_26));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_004_27));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_004_28));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_004_29));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_004_30));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_005_25));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_005_26));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_005_27));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_005_28));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_005_29));
//   currentArrayModels.Add(new CXGB(BB_USDJPY_XGB_005_30));

}
