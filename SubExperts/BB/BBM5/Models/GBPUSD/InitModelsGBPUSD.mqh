#include "ModelsGBPUSD.mqh"


void CreatModelBBM5_GBPUSD(CArrayObj* _arrayGBM,CArrayObj* _arrayRF,CArrayObj* _arrayXGB)
{
//   CArrayObj* currentArrayModels;
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_001_13));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_001_14));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_001_15));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_001_16));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_001_17));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_001_18));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_001_19));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_001_20));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_001_21));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_001_22));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_001_23));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_001_24));
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_002_13));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_002_14));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_002_15));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_002_16));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_002_17));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_002_18));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_002_19));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_002_20));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_002_21));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_002_22));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_002_23));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_002_24));
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_003_13));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_003_14));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_003_15));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_003_16));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_003_17));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_003_18));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_003_19));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_003_20));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_003_21));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_003_22));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_003_23));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_003_24));
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_004_13));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_004_14));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_004_15));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_004_16));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_004_17));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_004_18));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_004_19));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_004_20));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_004_21));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_004_22));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_004_23));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_004_24));
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_005_13));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_005_14));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_005_15));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_005_16));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_005_17));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_005_18));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_005_19));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_005_20));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_005_21));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_005_22));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_005_23));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_005_24));
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_006_13));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_006_14));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_006_15));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_006_16));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_006_17));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_006_18));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_006_19));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_006_20));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_006_21));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_006_22));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_006_23));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_006_24));
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_007_13));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_007_14));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_007_15));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_007_16));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_007_17));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_007_18));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_007_19));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_007_20));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_007_21));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_007_22));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_007_23));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_007_24));
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_008_13));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_008_14));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_008_15));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_008_16));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_008_17));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_008_18));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_008_19));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_008_20));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_008_21));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_008_22));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_008_23));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_008_24));
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_009_13));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_009_14));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_009_15));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_009_16));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_009_17));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_009_18));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_009_19));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_009_20));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_009_21));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_009_22));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_009_23));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_009_24));
//
//   _arrayGBM.Add(new CArrayObj());
//   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);
//
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_010_13));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_010_14));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_010_15));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_010_16));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_010_17));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_010_18));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_010_19));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_010_20));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_010_21));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_010_22));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_010_23));
//   currentArrayModels.Add(new CGBM(BBM5_GBPUSD_GBM_010_24));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_001_1));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_001_2));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_001_3));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_001_4));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_001_5));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_001_6));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_001_7));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_001_8));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_001_9));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_001_10));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_001_11));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_001_12));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_002_1));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_002_2));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_002_3));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_002_4));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_002_5));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_002_6));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_002_7));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_002_8));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_002_9));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_002_10));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_002_11));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_002_12));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_003_1));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_003_2));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_003_3));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_003_4));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_003_5));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_003_6));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_003_7));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_003_8));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_003_9));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_003_10));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_003_11));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_003_12));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_004_1));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_004_2));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_004_3));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_004_4));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_004_5));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_004_6));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_004_7));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_004_8));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_004_9));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_004_10));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_004_11));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_004_12));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_005_1));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_005_2));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_005_3));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_005_4));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_005_5));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_005_6));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_005_7));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_005_8));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_005_9));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_005_10));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_005_11));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_005_12));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_006_1));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_006_2));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_006_3));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_006_4));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_006_5));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_006_6));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_006_7));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_006_8));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_006_9));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_006_10));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_006_11));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_006_12));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_007_1));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_007_2));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_007_3));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_007_4));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_007_5));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_007_6));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_007_7));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_007_8));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_007_9));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_007_10));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_007_11));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_007_12));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_008_1));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_008_2));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_008_3));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_008_4));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_008_5));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_008_6));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_008_7));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_008_8));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_008_9));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_008_10));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_008_11));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_008_12));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_009_1));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_009_2));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_009_3));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_009_4));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_009_5));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_009_6));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_009_7));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_009_8));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_009_9));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_009_10));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_009_11));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_009_12));
//
//   _arrayRF.Add(new CArrayObj());
//   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);
//
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_010_1));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_010_2));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_010_3));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_010_4));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_010_5));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_010_6));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_010_7));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_010_8));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_010_9));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_010_10));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_010_11));
//   currentArrayModels.Add(new CRF(BBM5_GBPUSD_RF_010_12));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_001_25));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_001_26));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_001_27));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_001_28));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_001_29));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_001_30));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_001_31));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_001_32));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_001_33));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_001_34));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_001_35));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_001_36));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_002_25));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_002_26));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_002_27));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_002_28));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_002_29));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_002_30));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_002_31));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_002_32));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_002_33));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_002_34));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_002_35));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_002_36));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_003_25));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_003_26));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_003_27));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_003_28));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_003_29));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_003_30));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_003_31));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_003_32));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_003_33));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_003_34));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_003_35));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_003_36));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_004_25));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_004_26));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_004_27));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_004_28));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_004_29));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_004_30));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_004_31));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_004_32));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_004_33));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_004_34));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_004_35));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_004_36));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_005_25));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_005_26));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_005_27));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_005_28));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_005_29));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_005_30));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_005_31));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_005_32));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_005_33));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_005_34));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_005_35));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_005_36));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_006_25));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_006_26));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_006_27));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_006_28));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_006_29));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_006_30));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_006_31));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_006_32));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_006_33));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_006_34));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_006_35));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_006_36));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_007_25));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_007_26));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_007_27));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_007_28));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_007_29));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_007_30));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_007_31));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_007_32));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_007_33));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_007_34));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_007_35));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_007_36));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_008_25));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_008_26));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_008_27));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_008_28));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_008_29));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_008_30));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_008_31));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_008_32));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_008_33));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_008_34));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_008_35));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_008_36));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_009_25));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_009_26));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_009_27));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_009_28));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_009_29));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_009_30));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_009_31));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_009_32));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_009_33));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_009_34));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_009_35));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_009_36));
//
//   _arrayXGB.Add(new CArrayObj());
//   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);
//
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_010_25));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_010_26));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_010_27));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_010_28));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_010_29));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_010_30));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_010_31));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_010_32));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_010_33));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_010_34));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_010_35));
//   currentArrayModels.Add(new CXGB(BBM5_GBPUSD_XGB_010_36));

}
