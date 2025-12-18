#include "ModelsUSDJPY.mqh"


void CreatModelBREAKM5_USDJPY(CArrayObj* _arrayGBM,CArrayObj* _arrayRF,CArrayObj* _arrayXGB)
{
   CArrayObj* currentArrayModels;

   _arrayGBM.Add(new CArrayObj());
   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);

   currentArrayModels.Add(new CGBM(BREAKM5_USDJPY_GBM_001_7));
   currentArrayModels.Add(new CGBM(BREAKM5_USDJPY_GBM_001_8));
   currentArrayModels.Add(new CGBM(BREAKM5_USDJPY_GBM_001_9));
   currentArrayModels.Add(new CGBM(BREAKM5_USDJPY_GBM_001_10));
   currentArrayModels.Add(new CGBM(BREAKM5_USDJPY_GBM_001_11));
   currentArrayModels.Add(new CGBM(BREAKM5_USDJPY_GBM_001_12));

   _arrayGBM.Add(new CArrayObj());
   currentArrayModels = _arrayGBM.At(_arrayGBM.Total() - 1);

   currentArrayModels.Add(new CGBM(BREAKM5_USDJPY_GBM_002_7));
   currentArrayModels.Add(new CGBM(BREAKM5_USDJPY_GBM_002_8));
   currentArrayModels.Add(new CGBM(BREAKM5_USDJPY_GBM_002_9));
   currentArrayModels.Add(new CGBM(BREAKM5_USDJPY_GBM_002_10));
   currentArrayModels.Add(new CGBM(BREAKM5_USDJPY_GBM_002_11));
   currentArrayModels.Add(new CGBM(BREAKM5_USDJPY_GBM_002_12));

   _arrayRF.Add(new CArrayObj());
   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);

   currentArrayModels.Add(new CRF(BREAKM5_USDJPY_RF_001_1));
   currentArrayModels.Add(new CRF(BREAKM5_USDJPY_RF_001_2));
   currentArrayModels.Add(new CRF(BREAKM5_USDJPY_RF_001_3));
   currentArrayModels.Add(new CRF(BREAKM5_USDJPY_RF_001_4));
   currentArrayModels.Add(new CRF(BREAKM5_USDJPY_RF_001_5));
   currentArrayModels.Add(new CRF(BREAKM5_USDJPY_RF_001_6));

   _arrayRF.Add(new CArrayObj());
   currentArrayModels = _arrayRF.At(_arrayRF.Total() - 1);

   currentArrayModels.Add(new CRF(BREAKM5_USDJPY_RF_002_1));
   currentArrayModels.Add(new CRF(BREAKM5_USDJPY_RF_002_2));
   currentArrayModels.Add(new CRF(BREAKM5_USDJPY_RF_002_3));
   currentArrayModels.Add(new CRF(BREAKM5_USDJPY_RF_002_4));
   currentArrayModels.Add(new CRF(BREAKM5_USDJPY_RF_002_5));
   currentArrayModels.Add(new CRF(BREAKM5_USDJPY_RF_002_6));

   _arrayXGB.Add(new CArrayObj());
   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);

   currentArrayModels.Add(new CXGB(BREAKM5_USDJPY_XGB_001_13));
   currentArrayModels.Add(new CXGB(BREAKM5_USDJPY_XGB_001_14));
   currentArrayModels.Add(new CXGB(BREAKM5_USDJPY_XGB_001_15));
   currentArrayModels.Add(new CXGB(BREAKM5_USDJPY_XGB_001_16));
   currentArrayModels.Add(new CXGB(BREAKM5_USDJPY_XGB_001_17));
   currentArrayModels.Add(new CXGB(BREAKM5_USDJPY_XGB_001_18));

   _arrayXGB.Add(new CArrayObj());
   currentArrayModels = _arrayXGB.At(_arrayXGB.Total() - 1);

   currentArrayModels.Add(new CXGB(BREAKM5_USDJPY_XGB_002_13));
   currentArrayModels.Add(new CXGB(BREAKM5_USDJPY_XGB_002_14));
   currentArrayModels.Add(new CXGB(BREAKM5_USDJPY_XGB_002_15));
   currentArrayModels.Add(new CXGB(BREAKM5_USDJPY_XGB_002_16));
   currentArrayModels.Add(new CXGB(BREAKM5_USDJPY_XGB_002_17));
   currentArrayModels.Add(new CXGB(BREAKM5_USDJPY_XGB_002_18));

}
