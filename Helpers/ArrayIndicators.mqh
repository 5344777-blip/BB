class CArrayIndicators
{
   public: bool Init();

   private: CArrayObj _arr_cci;
   public: CArrayObj* Arr_cci() {return GetPointer(_arr_cci);};

   private: CArrayObj _arr_demarker;
   public: CArrayObj* Arr_demarker() {return GetPointer(_arr_demarker);};

   private: CArrayObj _arr_momentum;
   public: CArrayObj* Arr_momentum() {return GetPointer(_arr_momentum);};

   private: CArrayObj _arr_rsi;
   public: CArrayObj* Arr_rsi() {return GetPointer(_arr_rsi);};

   private: CArrayObj _arr_rvi;
   public: CArrayObj* Arr_rvi() {return GetPointer(_arr_rvi);};

   private: CArrayObj _arr_wpr;
   public: CArrayObj* Arr_wpr() {return GetPointer(_arr_wpr);};

   private: CArrayObj _arr_bearsPower;
   public: CArrayObj* Arr_bearsPower() {return GetPointer(_arr_bearsPower);};

   private: CArrayObj _arr_bullsPower;
   public: CArrayObj* Arr_bullsPower() {return GetPointer(_arr_bullsPower);};

   //private: CArrayObj _arr_adx;
   //public: CArrayObj* Arr_adx() {return GetPointer(_arr_adx);};

   private: CArrayObj _arr_cci_H1;
   public: CArrayObj* Arr_cci_H1() {return GetPointer(_arr_cci_H1);};

   private: CArrayObj _arr_demarker_H1;
   public: CArrayObj* Arr_demarker_H1() {return GetPointer(_arr_demarker_H1);};

   private: CArrayObj _arr_momentum_H1;
   public: CArrayObj* Arr_momentum_H1() {return GetPointer(_arr_momentum_H1);};

   private: CArrayObj _arr_rsi_H1;
   public: CArrayObj* Arr_rsi_H1() {return GetPointer(_arr_rsi_H1);};

   private: CArrayObj _arr_rvi_H1;
   public: CArrayObj* Arr_rvi_H1() {return GetPointer(_arr_rvi_H1);};

   private: CArrayObj _arr_wpr_H1;
   public: CArrayObj* Arr_wpr_H1() {return GetPointer(_arr_wpr_H1);};

   private: CArrayObj _arr_bearsPower_H1;
   public: CArrayObj* Arr_bearsPower_H1() {return GetPointer(_arr_bearsPower_H1);};

   private: CArrayObj _arr_bullsPower_H1;
   public: CArrayObj* Arr_bullsPower_H1() {return GetPointer(_arr_bullsPower_H1);};


   private: CArrayObj _arr_cci_M30;
   public: CArrayObj* Arr_cci_M30() {return GetPointer(_arr_cci_M30);};


   private: CArrayObj _arr_demarker_M30;
   public: CArrayObj* Arr_demarker_M30() {return GetPointer(_arr_demarker_M30);};

   private: CArrayObj _arr_momentum_M30;
   public: CArrayObj* Arr_momentum_M30() {return GetPointer(_arr_momentum_M30);};

   private: CArrayObj _arr_rsi_M30;
   public: CArrayObj* Arr_rsi_M30() {return GetPointer(_arr_rsi_M30);};

   private: CArrayObj _arr_rvi_M30;
   public: CArrayObj* Arr_rvi_M30() {return GetPointer(_arr_rvi_M30);};

   private: CArrayObj _arr_wpr_M30;
   public: CArrayObj* Arr_wpr_M30() {return GetPointer(_arr_wpr_M30);};


   private: CArrayObj _arr_bearsPower_M30;
   public: CArrayObj* Arr_bearsPower_M30() {return GetPointer(_arr_bearsPower_M30);};

   private: CArrayObj _arr_bullsPower_M30;
   public: CArrayObj* Arr_bullsPower_M30() {return GetPointer(_arr_bullsPower_M30);};


   private: CArrayObj _arr_cci_M5;
   public: CArrayObj* Arr_cci_M5() {return GetPointer(_arr_cci_M5);};


   private: CArrayObj _arr_demarker_M5;
   public: CArrayObj* Arr_demarker_M5() {return GetPointer(_arr_demarker_M5);};

   private: CArrayObj _arr_momentum_M5;
   public: CArrayObj* Arr_momentum_M5() {return GetPointer(_arr_momentum_M5);};

   private: CArrayObj _arr_rsi_M5;
   public: CArrayObj* Arr_rsi_M5() {return GetPointer(_arr_rsi_M5);};

   private: CArrayObj _arr_rvi_M5;
   public: CArrayObj* Arr_rvi_M5() {return GetPointer(_arr_rvi_M5);};

   private: CArrayObj _arr_wpr_M5;
   public: CArrayObj* Arr_wpr_M5() {return GetPointer(_arr_wpr_M5);};

   private: CArrayObj _arr_bearsPower_M5;
   public: CArrayObj* Arr_bearsPower_M5() {return GetPointer(_arr_bearsPower_M5);};

   private: CArrayObj _arr_bullsPower_M5;
   public: CArrayObj* Arr_bullsPower_M5() {return GetPointer(_arr_bullsPower_M5);};


   private: CArrayObj _arr_cci_M1;
   public: CArrayObj* Arr_cci_M1() {return GetPointer(_arr_cci_M1);};

   private: CArrayObj _arr_demarker_M1;
   public: CArrayObj* Arr_demarker_M1() {return GetPointer(_arr_demarker_M1);};

   private: CArrayObj _arr_momentum_M1;
   public: CArrayObj* Arr_momentum_M1() {return GetPointer(_arr_momentum_M1);};

   private: CArrayObj _arr_rsi_M1;
   public: CArrayObj* Arr_rsi_M1() {return GetPointer(_arr_rsi_M1);};

   private: CArrayObj _arr_rvi_M1;
   public: CArrayObj* Arr_rvi_M1() {return GetPointer(_arr_rvi_M1);};

   private: CArrayObj _arr_wpr_M1;
   public: CArrayObj* Arr_wpr_M1() {return GetPointer(_arr_wpr_M1);};

   private: CArrayObj _arr_bearsPower_M1;
   public: CArrayObj* Arr_bearsPower_M1() {return GetPointer(_arr_bearsPower_M1);};

   private: CArrayObj _arr_bullsPower_M1;
   public: CArrayObj* Arr_bullsPower_M1() {return GetPointer(_arr_bullsPower_M1);};
};


bool CArrayIndicators::Init()
{
   TesterHideIndicators(true);


   for(int i = 0; i < 6; i++)
   {
      _arr_cci.Add(new CiCCI());
      CiCCI* curentCCI = _arr_cci.At(i);
      if(!curentCCI.Create(_Symbol,PERIOD_M15,2 * i * 10 + 10,PRICE_TYPICAL)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_demarker.Add(new CiDeMarker());
      CiDeMarker* curentDeMarker = _arr_demarker.At(i);
      if(!curentDeMarker.Create(_Symbol,PERIOD_M15,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_momentum.Add(new CiMomentum());
      CiMomentum* curentMomentum = _arr_momentum.At(i);
      if(!curentMomentum.Create(_Symbol,PERIOD_M15,2 * i * 10 + 10,PRICE_CLOSE)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_rsi.Add(new CiRSI());
      CiRSI* curentRSI = _arr_rsi.At(i);
      if(!curentRSI.Create(_Symbol,PERIOD_M15,2 * i * 10 + 10,PRICE_CLOSE)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_rvi.Add(new CiRVI());
      CiRVI* curentRVI = _arr_rvi.At(i);
      if(!curentRVI.Create(_Symbol,PERIOD_M15,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_wpr.Add(new CiWPR());
      CiWPR* curentWPR = _arr_wpr.At(i);
      if(!curentWPR.Create(_Symbol,PERIOD_M15,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_bearsPower.Add(new CiBearsPower());
      CiBearsPower* curentBearsPower = _arr_bearsPower.At(i);
      if(!curentBearsPower.Create(_Symbol,PERIOD_M15,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_bullsPower.Add(new CiBullsPower());
      CiBullsPower* curentBullsPower = _arr_bullsPower.At(i);
      if(!curentBullsPower.Create(_Symbol,PERIOD_M15,2 * i * 10 + 10)) return false;
   }

   //for(int i = 0; i < 6; i++)
   //{
   //   _arr_adx.Add(new CiADX());
   //   CiADX* curentADX = _arr_adx.At(i);
   //   if(!curentADX.Create(_Symbol,PERIOD_M15,2 * i * 10 + 10,PRICE_TYPICAL)) return false;
   //}

   for(int i = 0; i < 6; i++)
   {
      _arr_cci_H1.Add(new CiCCI());
      CiCCI* curentCCI = _arr_cci_H1.At(i);
      if(!curentCCI.Create(_Symbol,PERIOD_H1,2 * i * 10 + 10,PRICE_TYPICAL)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_demarker_H1.Add(new CiDeMarker());
      CiDeMarker* curentDeMarker = _arr_demarker_H1.At(i);
      if(!curentDeMarker.Create(_Symbol,PERIOD_H1,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_momentum_H1.Add(new CiMomentum());
      CiMomentum* curentMomentum = _arr_momentum_H1.At(i);
      if(!curentMomentum.Create(_Symbol,PERIOD_H1,2 * i * 10 + 10,PRICE_CLOSE)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_rsi_H1.Add(new CiRSI());
      CiRSI* curentRSI = _arr_rsi_H1.At(i);
      if(!curentRSI.Create(_Symbol,PERIOD_H1,2 * i * 10 + 10,PRICE_CLOSE)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_rvi_H1.Add(new CiRVI());
      CiRVI* curentRVI = _arr_rvi_H1.At(i);
      if(!curentRVI.Create(_Symbol,PERIOD_H1,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_wpr_H1.Add(new CiWPR());
      CiWPR* curentWPR = _arr_wpr_H1.At(i);
      if(!curentWPR.Create(_Symbol,PERIOD_H1,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_bearsPower_H1.Add(new CiBearsPower());
      CiBearsPower* curentBearsPower = _arr_bearsPower_H1.At(i);
      if(!curentBearsPower.Create(_Symbol,PERIOD_H1,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_bullsPower_H1.Add(new CiBullsPower());
      CiBullsPower* curentBullsPower = _arr_bullsPower_H1.At(i);
      if(!curentBullsPower.Create(_Symbol,PERIOD_H1,2 * i * 10 + 10)) return false;
   }


   for(int i = 0; i < 6; i++)
   {
      _arr_cci_M30.Add(new CiCCI());
      CiCCI* curentCCI = _arr_cci_M30.At(i);
      if(!curentCCI.Create(_Symbol,PERIOD_M30,2 * i * 10 + 10,PRICE_TYPICAL)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_demarker_M30.Add(new CiDeMarker());
      CiDeMarker* curentDeMarker = _arr_demarker_M30.At(i);
      if(!curentDeMarker.Create(_Symbol,PERIOD_M30,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_momentum_M30.Add(new CiMomentum());
      CiMomentum* curentMomentum = _arr_momentum_M30.At(i);
      if(!curentMomentum.Create(_Symbol,PERIOD_M30,2 * i * 10 + 10,PRICE_CLOSE)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_rsi_M30.Add(new CiRSI());
      CiRSI* curentRSI = _arr_rsi_M30.At(i);
      if(!curentRSI.Create(_Symbol,PERIOD_M30,2 * i * 10 + 10,PRICE_CLOSE)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_rvi_M30.Add(new CiRVI());
      CiRVI* curentRVI = _arr_rvi_M30.At(i);
      if(!curentRVI.Create(_Symbol,PERIOD_M30,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_wpr_M30.Add(new CiWPR());
      CiWPR* curentWPR = _arr_wpr_M30.At(i);
      if(!curentWPR.Create(_Symbol,PERIOD_M30,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_bearsPower_M30.Add(new CiBearsPower());
      CiBearsPower* curentBearsPower = _arr_bearsPower_M30.At(i);
      if(!curentBearsPower.Create(_Symbol,PERIOD_M30,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_bullsPower_M30.Add(new CiBullsPower());
      CiBullsPower* curentBullsPower = _arr_bullsPower_M30.At(i);
      if(!curentBullsPower.Create(_Symbol,PERIOD_M30,2 * i * 10 + 10)) return false;
   }


   for(int i = 0; i < 6; i++)
   {
      _arr_cci_M5.Add(new CiCCI());
      CiCCI* curentCCI = _arr_cci_M5.At(i);
      if(!curentCCI.Create(_Symbol,PERIOD_M5,2 * i * 10 + 10,PRICE_TYPICAL)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_demarker_M5.Add(new CiDeMarker());
      CiDeMarker* curentDeMarker = _arr_demarker_M5.At(i);
      if(!curentDeMarker.Create(_Symbol,PERIOD_M5,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_momentum_M5.Add(new CiMomentum());
      CiMomentum* curentMomentum = _arr_momentum_M5.At(i);
      if(!curentMomentum.Create(_Symbol,PERIOD_M5,2 * i * 10 + 10,PRICE_CLOSE)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_rsi_M5.Add(new CiRSI());
      CiRSI* curentRSI = _arr_rsi_M5.At(i);
      if(!curentRSI.Create(_Symbol,PERIOD_M5,2 * i * 10 + 10,PRICE_CLOSE)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_rvi_M5.Add(new CiRVI());
      CiRVI* curentRVI = _arr_rvi_M5.At(i);
      if(!curentRVI.Create(_Symbol,PERIOD_M5,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_wpr_M5.Add(new CiWPR());
      CiWPR* curentWPR = _arr_wpr_M5.At(i);
      if(!curentWPR.Create(_Symbol,PERIOD_M5,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_bearsPower_M5.Add(new CiBearsPower());
      CiBearsPower* curentBearsPower = _arr_bearsPower_M5.At(i);
      if(!curentBearsPower.Create(_Symbol,PERIOD_M5,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_bullsPower_M5.Add(new CiBullsPower());
      CiBullsPower* curentBullsPower = _arr_bullsPower_M5.At(i);
      if(!curentBullsPower.Create(_Symbol,PERIOD_M5,2 * i * 10 + 10)) return false;
   }


   for(int i = 0; i < 6; i++)
   {
      _arr_cci_M1.Add(new CiCCI());
      CiCCI* curentCCI = _arr_cci_M1.At(i);
      if(!curentCCI.Create(_Symbol,PERIOD_M1,2 * i * 10 + 10,PRICE_TYPICAL)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_demarker_M1.Add(new CiDeMarker());
      CiDeMarker* curentDeMarker = _arr_demarker_M1.At(i);
      if(!curentDeMarker.Create(_Symbol,PERIOD_M1,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_momentum_M1.Add(new CiMomentum());
      CiMomentum* curentMomentum = _arr_momentum_M1.At(i);
      if(!curentMomentum.Create(_Symbol,PERIOD_M1,2 * i * 10 + 10,PRICE_CLOSE)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_rsi_M1.Add(new CiRSI());
      CiRSI* curentRSI = _arr_rsi_M1.At(i);
      if(!curentRSI.Create(_Symbol,PERIOD_M1,2 * i * 10 + 10,PRICE_CLOSE)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_rvi_M1.Add(new CiRVI());
      CiRVI* curentRVI = _arr_rvi_M1.At(i);
      if(!curentRVI.Create(_Symbol,PERIOD_M1,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_wpr_M1.Add(new CiWPR());
      CiWPR* curentWPR = _arr_wpr_M1.At(i);
      if(!curentWPR.Create(_Symbol,PERIOD_M1,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_bearsPower_M1.Add(new CiBearsPower());
      CiBearsPower* curentBearsPower = _arr_bearsPower_M1.At(i);
      if(!curentBearsPower.Create(_Symbol,PERIOD_M1,2 * i * 10 + 10)) return false;
   }

   for(int i = 0; i < 6; i++)
   {
      _arr_bullsPower_M1.Add(new CiBullsPower());
      CiBullsPower* curentBullsPower = _arr_bullsPower_M1.At(i);
      if(!curentBullsPower.Create(_Symbol,PERIOD_M1,2 * i * 10 + 10)) return false;
   }


   return true;
}