#include "ModelsBTCUSD.mqh"


void CreatModelBreak_BTCUSD(CArrayObj* _arrayGBM,CArrayObj* _arrayRF,CArrayObj* _arrayXGB)
{
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_1));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_10));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_11));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_12));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_13));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_14));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_15));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_16));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_17));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_18));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_2));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_3));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_4));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_5));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_6));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_7));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_8));
   _arrayRF.Add(new CRF(Break_BTCUSD_RF_9));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_1));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_10));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_11));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_12));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_13));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_14));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_15));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_16));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_17));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_18));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_2));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_3));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_4));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_5));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_6));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_7));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_8));
   _arrayXGB.Add(new CXGB(Break_BTCUSD_XGB_9));
}
