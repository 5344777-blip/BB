class CBBM5BaseTP:public COptObj_BaseFilter
{
   protected: void CreateAndAdd_P1(CPositionInfo* position);
   protected: void CreateAndAdd_P2(CPositionInfo* position){};

   protected: void CreateAndAdd_P1(){};
   protected: void CreateAndAdd_P2(){};
   protected: virtual void SetLevelLong();
   protected: virtual void SetLevelShort();

   protected : virtual bool Trade();
};


bool CBBM5BaseTP::Trade()
{
   for(int i = 0; i < TotalFilter(); i++)
   {
      double weightFilter =+ At(i).GetLevelNumberForSAGON();
   }
   return true;
}


void CBBM5BaseTP::SetLevelLong()
{
   int countLevel = 10;

   for(int i = 0; i < 10; i++)
   {
      _levelLong.Add(ExtExpert.GetBB_120_M5().Lower(1) + PointATR((int)((0.25 + 0.75 * ((double)i / (countLevel - 1))) * _optTP)));
   }
}


void CBBM5BaseTP::SetLevelShort()
{
   int countLevel = 10;

   for(int i = 0; i < 10; i++)
   {
      _levelShort.Add(ExtExpert.GetBB_120_M5().Upper(1) - PointATR((int)((0.25 + 0.75 * ((double)i / (countLevel - 1))) * _optTP)));
   }
}


void CBBM5BaseTP::CreateAndAdd_P1(CPositionInfo* position)
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();
   CCustomBB* bb_120_M15 = ExtExpert.GetBB_360_M5();

   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_100D1 = ExtExpert.GetBB_100_D1();
   CCustomMA *MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120H4 = ExtExpert.GetBB_120_H4();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBullM5;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBearM5;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   CArrayMABull *arrayBlueBull = waveBull.GetArrayBlue();
   CMABull *blueBull = arrayBlueBull.At(arrayBlueBull.Total() - 1);
   CArrayMABear *arrayBlueBear = waveBear.GetArrayBlue();
   CMABear *blueBear = arrayBlueBear.At(arrayBlueBear.Total() - 1);

   CArrayMABull *arrayGoldBull = waveBull.GetArrayGold();
   CMABull *goldBull = arrayGoldBull.At(arrayGoldBull.Total() - 1);
   CArrayMABear *arrayGoldBear = waveBear.GetArrayGold();
   CMABear *goldBear = arrayGoldBear.At(arrayGoldBear.Total() - 1);

   CArrayAquaBull *arrayAquaBull = waveBull.GetArrayAqua();
   CAquaBull* aquaBull = arrayAquaBull.At(arrayAquaBull.Total() - 1);
   CArrayAquaBear *arrayAquaBear = waveBear.GetArrayAqua();
   CAquaBear* aquaBear = arrayAquaBear.At(arrayAquaBear.Total() - 1);

   CArrayRed *arrayWaveBullH1 = ExtExpert.arrayWaveBullH1;
   CRedBull *waveBullH1 = arrayWaveBullH1.At(arrayWaveBullH1.Total() - 1);
   CArrayRed *arrayWaveBearH1 = ExtExpert.arrayWaveBearH1;
   CRedBear *waveBearH1 = arrayWaveBearH1.At(arrayWaveBearH1.Total() - 1);

   CArrayMABear *arrayBlueBearH1 = waveBearH1.GetArrayBlue();
   CMABear*blueBearH1 = arrayBlueBearH1.At(arrayBlueBearH1.Total() - 1);
   CArrayMABull *arrayBlueBullH1 = waveBullH1.GetArrayBlue();
   CMABull *blueBullH1 = arrayBlueBullH1.At(arrayBlueBullH1.Total() - 1);

   CArrayAquaBull *arrayAquaBullH1 = waveBullH1.GetArrayAqua();
   CAquaBull* aquaBullH1 = arrayAquaBullH1.At(arrayAquaBullH1.Total() - 1);
   CArrayAquaBear *arrayAquaBearH1 = waveBearH1.GetArrayAqua();
   CAquaBear* aquaBearH1 = arrayAquaBearH1.At(arrayAquaBearH1.Total() - 1);


   CArrayRed *arrayWaveM15Bear = ExtExpert.arrayWaveBear;
   CRedBear *waveM15Bear = arrayWaveM15Bear.At(arrayWaveM15Bear.Total() - 1);

   CArrayRed *arrayWaveM15Bull = ExtExpert.arrayWaveBull;
   CRedBull *waveM15Bull = arrayWaveM15Bull.At(arrayWaveM15Bull.Total() - 1);
   
   CArrayRed *arrayWaveH1Bear = ExtExpert.arrayWaveBearH1;
   CRedBear *waveH1Bear = arrayWaveH1Bear.At(arrayWaveH1Bear.Total() - 1);

   CArrayRed *arrayWaveH1Bull = ExtExpert.arrayWaveBullH1;
   CRedBull *waveH1Bull = arrayWaveH1Bull.At(arrayWaveH1Bull.Total() - 1);


   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());

   int aquaBullLength = (aquaBull != NULL) ? aquaBull.Length() : 0;
   int aquaBearLength = (aquaBear != NULL) ? aquaBear.Length() : 0;

   int numberBigWaveOpenBull = waveBull.GetArrayMagenta().NumberWave(indexPosition);
   int numberBigWaveOpenBear = waveBear.GetArrayMagenta().NumberWave(indexPosition);

   bool isSpecialBull = false;
   bool isSpecialBear = false;

   //int trueNumberBigWaveBull = waveBull.GetArrayMagenta().At(waveBull.GetArrayMagenta().Total() - 1).TrueNumber();
   int numberBigWaveBull = waveBull.GetArrayMagenta().NumberWave(1);
   int countStopedGreenDayBull = waveBull.CountStopedGreenDay(indexPosition);

   //int trueNumberBigWaveBear = waveBear.GetArrayMagenta().At(waveBear.GetArrayMagenta().Total() - 1).TrueNumber();
   int numberBigWaveBear = waveBear.GetArrayMagenta().NumberWave(1);
   int countStopedGreenDayBear = waveBear.CountStopedGreenDay(indexPosition);

   CGreenDayBull *lastGreenBull = waveBull.TotalStopedGreenDays() > 0 ? waveBull.GetGreenDay(waveBull.TotalStopedGreenDays() - 1) : NULL;
   CGreenDayBear *lastGreenBear = waveBear.TotalStopedGreenDays() > 0 ? waveBear.GetGreenDay(waveBear.TotalStopedGreenDays() - 1) : NULL;

   double rsiA10gBull = RSIAverageLowM5(10,aquaBearLength);
   double rsiA10gBear = RSIAverageHighM5(10,aquaBullLength);

   int numberBigWaveH1Bull = waveH1Bull.GetArrayMagenta().NumberWave(1);
   int numberBigWaveH1Bear = waveH1Bear.GetArrayMagenta().NumberWave(1);

   int numberBigWaveM15Bull = waveM15Bull.GetArrayMagenta().NumberWave(1);
   int numberBigWaveM15Bear = waveM15Bear.GetArrayMagenta().NumberWave(1);

   double h1Bear = 0;
   double h2Bear = 0;
   double h1Bull = 0;
   double h2Bull = 0;
   int countBarsAfterGreenBull = 0;
   int countBarsAfterGreenBear = 0;

   CGreenDayBullAdvanced *lastGreenDayBull = NULL;
   CGreenDayBearAdvanced *lastGreenDayBear = NULL;

   if(waveBull.TotalStopedGreenDays() > 0 && countStopedGreenDayBull >= 1)
   {
      lastGreenDayBull = waveBull.GetGreenDay(waveBull.TotalStopedGreenDays() - 1);
      h2Bull = (lastGreenDayBull.GetIsStart() && lastGreenDayBull.GetIsFinish()) ? lastGreenDayBull.H2() : 0;
      countBarsAfterGreenBull = Bars(_Symbol,PERIOD_M5,lastGreenDayBull.dtStopGreenDay,TimeCurrent());
   }

   if(waveBear.TotalStopedGreenDays() > 0 && countStopedGreenDayBear >= 1)
   {
      lastGreenDayBear = waveBear.GetGreenDay(waveBear.TotalStopedGreenDays() - 1);
      h2Bear = (lastGreenDayBear.GetIsStart() && lastGreenDayBear.GetIsFinish()) ? lastGreenDayBear.H2() : 0;
      countBarsAfterGreenBear = Bars(_Symbol,PERIOD_M5,lastGreenDayBear.dtStopGreenDay,TimeCurrent());
   }

   bool touch34BBLong = false;
   bool touch34BBShort = false;
   bool touchBBLong = false;
   bool touchBBShort = false;
   for(int i = 1; i < indexPosition; i++)
   {
      if(Bar_M5(i).High() > bb_120.Middle(i) + 0.24 * (bb_120.Upper(i) - bb_120.Lower(i)))
         touch34BBLong = true;

      if(Bar_M5(i).Low() < bb_120.Middle(i) - 0.24 * (bb_120.Upper(i) - bb_120.Lower(i)))
         touch34BBShort = true;

      if(Bar_M5(i).High() > bb_120.Middle(i) + 0.48 * (bb_120.Upper(i) - bb_120.Lower(i)))
         touchBBLong = true;

      if(Bar_M5(i).Low() < bb_120.Middle(i) - 0.48 * (bb_120.Upper(i) - bb_120.Lower(i)))
         touchBBShort = true;
   }

   bool aquaBullInto = (aquaBull != NULL) ? aquaBull.Into() : false;
   bool aquaBearInto = (aquaBear != NULL) ? aquaBear.Into() : false;

   int waveBullLength = (waveBull != NULL) ? waveBull.Length() : 0;
   int waveBearLength = (waveBear != NULL) ? waveBear.Length() : 0;
   int blueBullLengthH1 = (blueBullH1 != NULL) ? blueBullH1.Length() : 0;
   int blueBearLengthH1 = (blueBearH1 != NULL) ? blueBearH1.Length() : 0;
   int aquaBullLengthH1 = (aquaBullH1 != NULL) ? aquaBullH1.Length() : 0;
   int aquaBearLengthH1 = (aquaBearH1 != NULL) ? aquaBearH1.Length() : 0;
   int waveBullLengthH1 = (waveBullH1 != NULL) ? waveBullH1.Length() : 0;
   int waveBearLengthH1 = (waveBearH1 != NULL) ? waveBearH1.Length() : 0;

   int waveBullLengthM15 = (waveM15Bull != NULL) ? waveM15Bull.Length() : 0;
   int waveBearLengthM15 = (waveM15Bear != NULL) ? waveM15Bear.Length() : 0;

   bool aquaBullIntoH1 = (aquaBullH1 != NULL) ? aquaBullH1.Into() : false;
   bool aquaBearIntoH1 = (aquaBearH1 != NULL) ? aquaBearH1.Into() : false;
   bool blueBullIntoH1 = (blueBullH1 != NULL) ? blueBullH1.Into() : false;
   bool blueBearIntoH1 = (blueBearH1 != NULL) ? blueBearH1.Into() : false;
   bool waveBullIntoH1 = (waveBullH1 != NULL) ? waveBullH1.Into() : false;
   bool waveBearIntoH1 = (waveBearH1 != NULL) ? waveBearH1.Into() : false;
   bool waveBullIntoM15 = (waveM15Bull != NULL) ? waveM15Bull.Into() : false;
   bool waveBearIntoM15 = (waveM15Bear != NULL) ? waveM15Bear.Into() : false;
   bool waveBullInto = (waveBull != NULL) ? waveBull.Into() : false;
   bool waveBearInto = (waveBear != NULL) ? waveBear.Into() : false;

   double rsiWaveBull = RSIBullWithSearchFirstBarM5(waveBull.Length() - waveBull.IndexHigh() + 1,waveBull.IndexHigh());
   double rsiWaveBear = RSIBearWithSearchFirstBarM5(waveBear.Length() - waveBear.IndexLow() + 1,waveBear.IndexLow());

   double rsiBearLong = RSIBearWithSearchFirstBarM5(waveBull.IndexHigh() - aquaBullLength + 1,aquaBullLength);
   double rsiBullLong = RSILowM5(100,waveBull.IndexHigh());
   double rsiBullShort = RSIBullWithSearchFirstBarM5(waveBear.IndexLow() - aquaBearLength + 1,aquaBearLength);
   double rsiBearShort = RSIHighM5(100,waveBear.IndexLow());

   double deltaBBPenetrationLong = INT_MIN;
   double deltaBBPenetrationShort = INT_MIN;
   for(int i=1;i <= aquaBullLength;i++)
   {
      deltaBBPenetrationLong = MathMax(deltaBBPenetrationLong,bb_120.Lower(i) - Bar_M5(i).Low());
   }
   for(int i=1;i <= aquaBearLength;i++)
   {
      deltaBBPenetrationShort = MathMax(deltaBBPenetrationShort,Bar_M5(i).High() - bb_120.Upper(i));
   }

   double totalAquaSpecialBear = 0;
   double totalAquaSpecialBull = 0;
   for(int i=0; i <= arrayAquaBear.Total() - 1;i++)
   {
      if(arrayAquaBear.At(i).IsSpecial())
         totalAquaSpecialBear = totalAquaSpecialBear + 1;
   }
   for(int i=0; i <= arrayAquaBull.Total() - 1;i++)
   {
      if(arrayAquaBull.At(i).IsSpecial())
         totalAquaSpecialBull = totalAquaSpecialBull + 1;
   }

   double totalGoldSpecialBull = 0;
   double totalGoldSpecialBear = 0;
   for(int i = 0; i <= arrayGoldBull.Total() - 1; i++)
   {
      if(arrayGoldBull.At(i).IsSpecial())
         totalGoldSpecialBull = totalGoldSpecialBull + 1;
   }
   for(int i = 0; i <= arrayGoldBear.Total() - 1;i++)
   {
      if(arrayGoldBear.At(i).IsSpecial())
         totalGoldSpecialBear = totalGoldSpecialBear + 1;
   }

   double saw100 = SawM5(100,1);
   double saw300 = SawM5(300,1);
   double saw500 = SawM5(500,1);
   double saw1000 = SawM5(1000,1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   //0
   Create();
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(1000,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(1000,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //1
   Create();
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverMiddle(400,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderMiddle(400,indexPosition);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //2
   Create();
   GetLastTest1()._leftLong = BB_120H1.CountBarsUnderLower(300,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsOverUpper(300,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;

   //3
   Create(1);
   GetLastTest1()._leftLong = BB_120H1.CountBarsOverUpper(300,indexPosition);
   GetLastTest1()._leftShort = BB_120H1.CountBarsUnderLower(300,indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 200;
   
   //4
   Create();
   GetLastTest1()._leftLong = BB_120H1.Upper(1) - bb_120.Lower(1);
   GetLastTest1()._leftShort = bb_120.Upper(1) - BB_120H1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1200;

   //5
   Create(0);
   GetLastTest1()._leftLong = waveBullIntoH1 ? waveBullLengthH1 : INT_MAX;
   GetLastTest1()._leftShort = waveBearIntoH1 ? waveBearLengthH1 : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //6
   Create(0);
   GetLastTest1()._leftLong = waveBearIntoH1 ? waveBearLengthH1 : INT_MAX;
   GetLastTest1()._leftShort = waveBullIntoH1 ? waveBullLengthH1 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;


   //7
   Create(0);
   GetLastTest1()._leftLong = waveBullIntoM15 ? waveBullLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = waveBearIntoM15 ? waveBearLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 2000;

   //8
   Create(0);
   GetLastTest1()._leftLong = waveBearIntoM15 ? waveBearLengthM15 : INT_MAX;
   GetLastTest1()._leftShort = waveBullIntoM15 ? waveBullLengthM15 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 1000;
   
   //9
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoH1 && arrayBlueBearH1.Total() <= 4 && blueBearIntoH1) ? blueBearLengthH1 : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoH1 && arrayBlueBullH1.Total() <= 4 && blueBullIntoH1) ? blueBullLengthH1 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

   //10
   Create(0);
   GetLastTest1()._leftLong = (waveBullIntoH1 && arrayWaveBullH1.Total() <= 3 && aquaBullIntoH1) ? aquaBullLengthH1 : INT_MAX;
   GetLastTest1()._leftShort = (waveBearIntoH1 && arrayAquaBearH1.Total() <= 3 && aquaBearIntoH1) ? aquaBearLengthH1 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 600;

   //11
   Create(0);
   GetLastTest1()._leftLong = (waveBearIntoH1 && arrayAquaBearH1.Total() <= 3 && aquaBearIntoH1) ? aquaBearLengthH1 : INT_MAX;
   GetLastTest1()._leftShort = (waveBullIntoH1 && arrayAquaBullH1.Total() <= 3 && aquaBullIntoH1) ? aquaBullLengthH1 : INT_MAX;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 30;
   GetLastTest1()._finish = 300;

   //12
   Create(0);
   GetLastTest1()._leftLong = bb_120_M15.Middle(10) - bb_120_M15.Middle(1);
   GetLastTest1()._leftShort = bb_120_M15.Middle(1) - bb_120_M15.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;
   
   //13
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Middle(10) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - BB_120H1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //14
   Create();
   GetLastTest1()._leftLong = BB_120H4.Middle(10) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - BB_120H4.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //15
   Create();
   GetLastTest1()._leftLong = BB_100D1.Middle(10) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - BB_100D1.Middle(10);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -1000;
   GetLastTest1()._finish = 1000;

   //16
   Create();
   GetLastTest1()._leftLong = bb_120.Lower(1) - bb_120_M15.Middle(1);
   GetLastTest1()._leftShort = bb_120_M15.Middle(1) - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;
   
   //17
   Create();
   GetLastTest1()._leftLong = bb_120.Lower(1) - BB_120H1.Middle(1);
   GetLastTest1()._leftShort = BB_120H1.Middle(1) - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -3000;
   GetLastTest1()._finish = 3000;

   //18
   Create();
   GetLastTest1()._leftLong = bb_120.Lower(1) - BB_120H4.Middle(1);
   GetLastTest1()._leftShort = BB_120H4.Middle(1) - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -4000;
   GetLastTest1()._finish = 4000;

   //19
   Create();
   GetLastTest1()._leftLong = bb_120.Lower(1) - BB_100D1.Middle(1);
   GetLastTest1()._leftShort = BB_100D1.Middle(1) - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -6000;
   GetLastTest1()._finish = 6000;

   //20
   Create();
   GetLastTest1()._leftLong = bb_120.Lower(1) - bb_120.Upper(waveBullLength);
   GetLastTest1()._leftShort = bb_120.Lower(waveBearLength) - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 1200;

   //21
   Create(0);
   GetLastTest1()._leftLong = BB_120H1.Upper(1) - BB_120H1.Upper(5);
   GetLastTest1()._leftShort = BB_120H1.Lower(5) - BB_120H1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //22
   Create(0);
   GetLastTest1()._leftLong = bb_120.Upper(1) - bb_120.Upper(5);
   GetLastTest1()._leftShort = bb_120.Lower(5) - bb_120.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //23
   Create(0);
   GetLastTest1()._leftLong = bb_120_M15.Upper(1) - bb_120_M15.Upper(5);
   GetLastTest1()._leftShort = bb_120_M15.Lower(5) - bb_120_M15.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //24
   Create(0);
   GetLastTest1()._leftLong = BB_120_M1.Upper(1) - BB_120_M1.Upper(5);
   GetLastTest1()._leftShort = BB_120_M1.Lower(5) - BB_120_M1.Lower(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -400;
   GetLastTest1()._finish = 400;

   //25
   Create(4);
   GetLastTest1()._leftLong = bb_120.Lower(1) - bb_120.Lower(5);
   GetLastTest1()._leftShort = bb_120.Upper(5) - bb_120.Upper(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = -200;
   GetLastTest1()._finish = 200;

   //26
   Create(4);
   GetLastTest1()._leftLong = bb_120.CountBarsUnderMA(150);
   GetLastTest1()._leftShort = bb_120.CountBarsOverMA(150);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 150;

   //27
   Create(4);
   GetLastTest1()._leftLong = bb_120_M15.CountBarsUnderMA(150);
   GetLastTest1()._leftShort = bb_120_M15.CountBarsOverMA(150);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 150;
   
   //28
   Create();
   GetLastTest1()._leftLong = BB_120H1.Delta(1);
   GetLastTest1()._leftShort = BB_120H1.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 800;
   GetLastTest1()._finish = 3500;

   //29
   Create(3);
   GetLastTest1()._leftLong = bb_120.Delta(1);
   GetLastTest1()._leftShort = bb_120.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 300;
   GetLastTest1()._finish = 1600;

   //30
   Create();
   GetLastTest1()._leftLong = bb_120_M15.Delta(1);
   GetLastTest1()._leftShort = bb_120_M15.Delta(1);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 500;

   //31
   Create();
   GetLastTest1()._leftLong = BB_120_M1.Delta(1);
   GetLastTest1()._leftShort = BB_120_M1.Delta(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1000;

   //32
   Create(5);
   GetLastTest1()._leftLong = ATR(1) / (Bar_M5(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._leftShort = ATR(1) / (Bar_M5(1).Close() + DBL_EPSILON) / _Point;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 2500;

   //33
   Create(6);
   GetLastTest1()._leftLong = saw100;
   GetLastTest1()._leftShort = saw100;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 10;

   //34
   Create(6);
   GetLastTest1()._leftLong = saw300;
   GetLastTest1()._leftShort = saw300;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //35
   Create(6);
   GetLastTest1()._leftLong = saw500;
   GetLastTest1()._leftShort = saw500;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;

   //36
   Create(6);
   GetLastTest1()._leftLong = saw1000;
   GetLastTest1()._leftShort = saw1000;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;
   
   //37
   Create(6);
   GetLastTest1()._leftLong = SawM5(25,1);
   GetLastTest1()._leftShort = SawM5(25,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 3;
   GetLastTest1()._finish = 15;
   
   //38
   Create(8);
   GetLastTest1()._leftLong = KK(100,1,PERIOD_M5);
   GetLastTest1()._leftShort = KK(100,1,PERIOD_M5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;

   //39
   Create(8);
   GetLastTest1()._leftLong = KK(200,1,PERIOD_M5);
   GetLastTest1()._leftShort = KK(200,1,PERIOD_M5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.4;
   GetLastTest1()._finish = 3;
   
   //40
   Create(9);
   GetLastTest1()._leftLong = KK(20,1,PERIOD_M5);
   GetLastTest1()._leftShort = KK(20,1,PERIOD_M5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.2;
   GetLastTest1()._finish = 5;

   //41
   Create();
   GetLastTest1()._leftLong = SawM5(indexPosition,1);
   GetLastTest1()._leftShort = SawM5(indexPosition,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 4;
   GetLastTest1()._finish = 10;

   //42
   Create();
   GetLastTest1()._leftLong = KK(indexPosition,1,PERIOD_M5);
   GetLastTest1()._leftShort = KK(indexPosition,1,PERIOD_M5);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 3;

   //43
   Create(10);
   GetLastTest1()._leftLong = maxVolM5(50);
   GetLastTest1()._leftShort = maxVolM5(50);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //44
   Create();
   GetLastTest1()._leftLong = maxVolM5(25);
   GetLastTest1()._leftShort = maxVolM5(25);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 200;
   GetLastTest1()._finish = 1000;

   //45
   Create(12);
   GetLastTest1()._leftLong = rsiBullLong;
   GetLastTest1()._leftShort = rsiBearShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //46
   Create(12);
   GetLastTest1()._leftLong = rsiBearLong;
   GetLastTest1()._leftShort = rsiBullShort;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 5;

   //47
   Create(12);
   GetLastTest1()._leftLong = rsiBullLong/(rsiBearLong + DBL_EPSILON);
   GetLastTest1()._leftShort = rsiBearShort/(rsiBullShort + DBL_EPSILON);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.2;
   GetLastTest1()._finish = 4;

   //48
   Create(13);
   GetLastTest1()._leftLong = RSITouchBBHighM5(aquaBullLength);
   GetLastTest1()._leftShort = RSITouchBBLowM5(aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 4;

   //49
   Create(13);
   GetLastTest1()._leftLong = RSITouchBBLowM5(1);
   GetLastTest1()._leftShort = RSITouchBBHighM5(1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 4;

   //50
   Create(14);
   GetLastTest1()._leftLong = HowManyBearCandM5(50,aquaBullLength);
   GetLastTest1()._leftShort = HowManyBullCandM5(50,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 30;

   //51
   Create(14);
   GetLastTest1()._leftLong = HowManyBearCandM5(50,1);
   GetLastTest1()._leftShort = HowManyBullCandM5(50,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 30;

   //52
   Create(14);
   GetLastTest1()._leftLong = HowManyBearCandM5(25,1);
   GetLastTest1()._leftShort = HowManyBullCandM5(25,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 5;
   GetLastTest1()._finish = 30;

   //53
   Create();
   GetLastTest1()._leftLong = RSIAverageLowM5(10,1);
   GetLastTest1()._leftShort = RSIAverageHighM5(10,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //54
   Create();
   GetLastTest1()._leftLong = RSIAverageLowM5(20,1);
   GetLastTest1()._leftShort = RSIAverageHighM5(20,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //55
   Create();
   GetLastTest1()._leftLong = RSIAverageLowM5(50,1);
   GetLastTest1()._leftShort = RSIAverageHighM5(50,1);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //56
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM5(20,aquaBullLength);
   GetLastTest1()._leftShort = RSIAverageLowM5(20,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //57
   Create();
   GetLastTest1()._leftLong = RSIAverageHighM5(50,aquaBullLength);
   GetLastTest1()._leftShort = RSIAverageLowM5(50,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = -100;
   GetLastTest1()._finish = 300;

   //58
   Create();
   GetLastTest1()._leftLong = RSIBearWithSearchFirstBarM5(waveBull.IndexHigh() - aquaBullLength + 1,aquaBullLength);
   GetLastTest1()._leftShort = RSIBullWithSearchFirstBarM5(waveBear.IndexLow() - aquaBearLength + 1,aquaBearLength);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1.5;
   GetLastTest1()._finish = 5;

   //59
   Create();
   GetLastTest1()._leftLong = Bar_M5(1).IsBull() ? Bar_M5(1).BodySize() : 0;
   GetLastTest1()._leftShort = Bar_M5(1).IsBear() ? Bar_M5(1).BodySize() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;

   //60
   Create();
   GetLastTest1()._leftLong = Bar_M5(1).IsBear() ? Bar_M5(1).BodySize() : 0;
   GetLastTest1()._leftShort = Bar_M5(1).IsBull() ? Bar_M5(1).BodySize() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 500;
   
   //61
   Create(17);
   GetLastTest1()._leftLong = Bar_M5(1).ShadeHigh();
   GetLastTest1()._leftShort = Bar_M5(1).ShadeLow();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 60;
   GetLastTest1()._finish = 300;

   //62
   Create(18);
   GetLastTest1()._leftLong = K12BullM5(20);
   GetLastTest1()._leftShort = K12BearM5(20);
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0.1;
   GetLastTest1()._finish = 2;

   //63
   Create(19);
   GetLastTest1()._leftLong = arrayAquaBull.Total();
   GetLastTest1()._leftShort = arrayAquaBear.Total();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //64
   Create();
   GetLastTest1()._leftLong = totalAquaSpecialBull;
   GetLastTest1()._leftShort = totalAquaSpecialBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //65
   Create();
   GetLastTest1()._leftLong = totalGoldSpecialBull;
   GetLastTest1()._leftShort = totalGoldSpecialBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //66
   Create();
   GetLastTest1()._leftLong = waveBullInto ? waveBull.NewZIndex() : 0;
   GetLastTest1()._leftShort = waveBearInto ? waveBear.NewZIndex() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //67
   Create();
   GetLastTest1()._leftLong = waveBullLength;
   GetLastTest1()._leftShort = waveBearLength;
   GetLastTest1()._sign = SIGN_LESS;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 20;
   GetLastTest1()._finish = 100;

   //68
   Create();
   GetLastTest1()._leftLong = waveBullInto ? waveBull.Height() : 0;
   GetLastTest1()._leftShort = waveBearInto ? waveBear.Height() : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 1000;
   GetLastTest1()._finish = 5000;

   //69
   Create();
   GetLastTest1()._leftLong = indexPosition;
   GetLastTest1()._leftShort = indexPosition;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 150;

   //70
   Create();
   GetLastTest1()._leftLong = aquaBullInto ? aquaBullLength : 0;
   GetLastTest1()._leftShort = aquaBearInto ?  aquaBearLength : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 50;
   GetLastTest1()._finish = 150;

   //71
   Create();
   GetLastTest1()._leftLong = Bar_M5(1).Close() - bb_120.Lower(indexPosition);
   GetLastTest1()._leftShort = bb_120.Upper(indexPosition) - Bar_M5(1).Close();
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 500;
   GetLastTest1()._finish = 1400;


////////// Length

   //72
   Create();
   GetLastTest1()._leftLong = touch34BBLong ? 1 : 0;
   GetLastTest1()._leftShort = touch34BBShort ? 1 : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 3000;

   //73
   Create();
   GetLastTest1()._leftLong = touchBBLong ? 1 : 0;
   GetLastTest1()._leftShort = touchBBShort ? 1 : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 3000;

   //74
   Create();
   GetLastTest1()._leftLong = bb_120.Lower(indexPosition) - bb_120.Upper(waveBullLength);
   GetLastTest1()._leftShort = bb_120.Lower(waveBearLength) - bb_120.Upper(indexPosition);
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_POINT_ATR;
   GetLastTest1()._start = 400;
   GetLastTest1()._finish = 3000;

   //75
   Create();
   GetLastTest1()._leftLong = numberBigWaveBull;
   GetLastTest1()._leftShort = numberBigWaveBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 10;

   //76
   Create();
   GetLastTest1()._leftLong = countStopedGreenDayBull;
   GetLastTest1()._leftShort = countStopedGreenDayBear;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 0;
   GetLastTest1()._finish = 9;

   //77
   Create();
   GetLastTest1()._leftLong = h2Bull > 0 ? countBarsAfterGreenBull : 0;
   GetLastTest1()._leftShort = h2Bear > 0 ? countBarsAfterGreenBear : 0;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 1;
   GetLastTest1()._finish = 100;

   //78
   Create();
   GetLastTest1()._leftLong = datetimeNow.hour;
   GetLastTest1()._leftShort = datetimeNow.hour;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

   //79
   Create();
   GetLastTest1()._leftLong = datetimeNow.day_of_week;
   GetLastTest1()._leftShort = datetimeNow.day_of_week;
   GetLastTest1()._sign = SIGN_MORE;
   GetLastTest1()._right = FUN_VARIABLE;
   GetLastTest1()._start = 2;
   GetLastTest1()._finish = 22;

  ///MQL
   for(int i = 0; i < ExtArrInd.Arr_cci_M5().Total(); i++)
   {
      CiCCI* curentCCI = ExtArrInd.Arr_cci_M5().At(i);
      curentCCI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentCCI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentCCI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_demarker_M5().Total(); i++)
   {
      CiDeMarker* curentDeMarker = ExtArrInd.Arr_demarker_M5().At(i);
      curentDeMarker.Refresh();
      Create();
      GetLastTest1()._leftLong = curentDeMarker.Main(1) - 0.5;
      GetLastTest1()._leftShort = 0.5 - curentDeMarker.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_momentum_M5().Total(); i++)
   {
      CiMomentum* curentMomentum = ExtArrInd.Arr_momentum_M5().At(i);
      curentMomentum.Refresh();
      Create();
      GetLastTest1()._leftLong = curentMomentum.Main(1) - 100;
      GetLastTest1()._leftShort = 100 - curentMomentum.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_rsi_M5().Total(); i++)
   {
      CiRSI* curentRSI = ExtArrInd.Arr_rsi_M5().At(i);
      curentRSI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRSI.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentRSI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_rvi_M5().Total(); i++)
   {
      CiRVI* curentRVI = ExtArrInd.Arr_rvi_M5().At(i);
      curentRVI.Refresh();
      Create();
      GetLastTest1()._leftLong = curentRVI.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentRVI.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_wpr_M5().Total(); i++)
   {
      CiWPR* curentWPR = ExtArrInd.Arr_wpr_M5().At(i);
      curentWPR.Refresh();
      Create();
      GetLastTest1()._leftLong = curentWPR.Main(1) - 50;
      GetLastTest1()._leftShort = 50 - curentWPR.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_bearsPower_M5().Total(); i++)
   {
      CiBearsPower* curentBearsPower = ExtArrInd.Arr_bearsPower_M5().At(i);
      curentBearsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBearsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBearsPower.Main(1);
   }

   for(int i = 0; i < ExtArrInd.Arr_bullsPower_M5().Total(); i++)
   {
      CiBullsPower* curentBullsPower = ExtArrInd.Arr_bullsPower_M5().At(i);
      curentBullsPower.Refresh();
      Create();
      GetLastTest1()._leftLong = curentBullsPower.Main(1) - 0;
      GetLastTest1()._leftShort = 0 - curentBullsPower.Main(1);
   }

   SetLevelLong();
   SetLevelShort();

   Create();
   GetLastTest1()._leftLong = iOpen(Symbol(),PERIOD_M15,1);
   GetLastTest1()._leftShort = iOpen(Symbol(),PERIOD_M15,1);

   Create();
   GetLastTest1()._leftLong = iHigh(Symbol(),PERIOD_M15,1);
   GetLastTest1()._leftShort = iHigh(Symbol(),PERIOD_M15,1);

   Create();
   GetLastTest1()._leftLong = iLow(Symbol(),PERIOD_M15,1);
   GetLastTest1()._leftShort = iLow(Symbol(),PERIOD_M15,1);

   Create();
   GetLastTest1()._leftLong = iClose(Symbol(),PERIOD_M15,1);
   GetLastTest1()._leftShort = iClose(Symbol(),PERIOD_M15,1);

   Create();
   GetLastTest1()._leftLong = (double)iTime(Symbol(),PERIOD_M15,1);
   GetLastTest1()._leftShort = (double)iTime(Symbol(),PERIOD_M15,1);

   Create();
   GetLastTest1()._leftLong = position.PriceOpen();
   GetLastTest1()._leftShort = position.PriceOpen();

   for(int i = 0; i < _levelLong.Total(); i++)
   {
      Create();
      GetLastTest1()._leftLong = _levelLong.At(i);
      GetLastTest1()._leftShort = _levelShort.At(i);
   }

}
