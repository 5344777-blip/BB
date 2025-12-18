#include "..\Trend\HighVol\HeadTrendHighVol.mqh"

#include "ExpertAdvanced.mqh"

//#include "..\SubExperts\BB\BB\Symbols\USDCAD\SubExpertBBUSDCAD.mqh"
//#include "..\SubExperts\Break\Break\Symbols\USDCAD\SubExpertBreakUSDCAD.mqh"
//#include "..\SubExperts\Green\Green\Symbols\USDCAD\SubExpertGreenUSDCAD.mqh"
//#include "..\SubExperts\MA240\MA240\Symbols\USDCAD\SubExpertMA240USDCAD.mqh"
//#include "..\SubExperts\MA120\MA120\Symbols\USDCAD\SubExpertMA120USDCAD.mqh"
//
//#include "..\SubExperts\BB\BBM1\Symbols\USDCAD\SubExpertBBM1USDCAD.mqh"
//#include "..\SubExperts\Break\BreakM1\Symbols\USDCAD\SubExpertBreakM1USDCAD.mqh"
//#include "..\SubExperts\Green\GreenM1\Symbols\USDCAD\SubExpertGreenM1USDCAD.mqh"
//#include "..\SubExperts\MA240\MA240M1\Symbols\USDCAD\SubExpertMA240M1USDCAD.mqh"
//#include "..\SubExperts\MA120\MA120M1\Symbols\USDCAD\SubExpertMA120M1USDCAD.mqh"
//#include "..\SubExperts\Reversal\ReversalM1\Symbols\USDCAD\SubExpertReversalM1USDCAD.mqh"
//
//#include "..\SubExperts\BB\BBM5\Symbols\USDCAD\SubExpertBBM5USDCAD.mqh"
//#include "..\SubExperts\Green\GreenM5\Symbols\USDCAD\SubExpertGreenM5USDCAD.mqh"
//#include "..\SubExperts\Break\BreakM5\Symbols\USDCAD\SubExpertBreakM5USDCAD.mqh"
//#include "..\SubExperts\MA240\MA240M5\Symbols\USDCAD\SubExpertMA240M5USDCAD.mqh"
//#include "..\SubExperts\MA120\MA120M5\Symbols\USDCAD\SubExpertMA120M5USDCAD.mqh"
//
//#include "..\SubExperts\BB\BBM30\Symbols\USDCAD\SubExpertBBM30USDCAD.mqh"
//#include "..\SubExperts\Break\BreakM30\Symbols\USDCAD\SubExpertBreakM30USDCAD.mqh"
//#include "..\SubExperts\Green\GreenM30\Symbols\USDCAD\SubExpertGreenM30USDCAD.mqh"
//
//#include "..\SubExperts\BB\BBH1\Symbols\USDCAD\SubExpertBBH1USDCAD.mqh"
//#include "..\SubExperts\MA120\MA120H1\Symbols\USDCAD\SubExpertMA120H1USDCAD.mqh"
//#include "..\SubExperts\Green\GreenH1\Symbols\USDCAD\SubExpertGreenH1USDCAD.mqh"
//
//#include "..\SubExperts\BackSpecial\BackSpecial\Symbols\USDCAD\SubExpertBackSpecialUSDCAD.mqh"
//#include "..\SubExperts\BackSpecial\BackSpecialM5\Symbols\USDCAD\SubExpertBackSpecialM5USDCAD.mqh"
//#include "..\SubExperts\Reversal\Reversal\Symbols\USDCAD\SubExpertReversalUSDCAD.mqh"
//#include "..\SubExperts\Reversal\ReversalM5\Symbols\USDCAD\SubExpertReversalM5USDCAD.mqh"


class CExpertAdvancedUSDCAD : public CExpertAdvanced
{
   public: CExpertAdvancedUSDCAD();
   public: ~CExpertAdvancedUSDCAD(){};
   public: virtual void SetTrend();
};


CExpertAdvancedUSDCAD::CExpertAdvancedUSDCAD():
CExpertAdvanced()
{
//   _arraySubExpert.Add(new CSubExpertBBUSDCAD());
//   _arraySubExpert.Add(new CSubExpertBreakUSDCAD());
//   _arraySubExpert.Add(new CSubExpertGreenUSDCAD());
//   _arraySubExpert.Add(new CSubExpertMA240USDCAD());
//   _arraySubExpert.Add(new CSubExpertMA120USDCAD());
//
//   _arraySubExpert.Add(new CSubExpertBBM1USDCAD());
//   _arraySubExpert.Add(new CSubExpertBreakM1USDCAD());
//   _arraySubExpert.Add(new CSubExpertGreenM1USDCAD());
//   _arraySubExpert.Add(new CSubExpertMA120M1USDCAD());
//   _arraySubExpert.Add(new CSubExpertReversalM1USDCAD());
//
//   _arraySubExpert.Add(new CSubExpertBBM5USDCAD());
//   _arraySubExpert.Add(new CSubExpertBreakM5USDCAD());
//   _arraySubExpert.Add(new CSubExpertGreenM5USDCAD());
//   _arraySubExpert.Add(new CSubExpertMA240M5USDCAD());
//   _arraySubExpert.Add(new CSubExpertMA120M5USDCAD());
//
//   _arraySubExpert.Add(new CSubExpertBBM30USDCAD());
//   _arraySubExpert.Add(new CSubExpertBreakM30USDCAD());
//
//   _arraySubExpert.Add(new CSubExpertBBH1USDCAD());
//   _arraySubExpert.Add(new CSubExpertMA120H1USDCAD());
//   _arraySubExpert.Add(new CSubExpertGreenH1USDCAD());
//
//   _arraySubExpert.Add(new CSubExpertBackSpecialUSDCAD());
//   _arraySubExpert.Add(new CSubExpertBackSpecialM5USDCAD());
//   _arraySubExpert.Add(new CSubExpertReversalUSDCAD());
//   _arraySubExpert.Add(new CSubExpertReversalM5USDCAD());


   _countNumberNormal = 2;
}


void CExpertAdvancedUSDCAD::SetTrend()
{
   arrayGreenDayBear = new CArrayGreenDayBear(m_BB,&_ATR,4,4,60,clrGreen,"GreenDay",InpIsDrawWaveM15,2);
   arrayGreenDayBull = new CArrayGreenDayBull(m_BB,&_ATR,4,4,60,clrGreen,"GreenDay",InpIsDrawWaveM15,2);
   arrayWaveBull = new CArrayRedBull_M15_120_MediumVol(arrayGreenDayBull,arrayGreenDayBear,m_MA_240_15);
   arrayWaveBear = new CArrayRedBear_M15_120_MediumVol(arrayGreenDayBear,arrayGreenDayBull,m_MA_240_15);

   arrayGreenDayBearH1 = new CArrayGreenDayBear(m_BB_480_M15,GetPointer(_ATR),8,8,100,clrGreen,"GreenDayH1",InpIsDrawWaveH1,4);
   arrayGreenDayBullH1 = new CArrayGreenDayBull(m_BB_480_M15,GetPointer(_ATR),8,8,100,clrGreen,"GreenDayH1",InpIsDrawWaveH1,4);
   arrayWaveBearH1 = new CArrayRedBear_M15_480_MediumVol(arrayGreenDayBearH1,arrayGreenDayBullH1,m_MA_960_15);
   arrayWaveBullH1 = new CArrayRedBull_M15_480_MediumVol(arrayGreenDayBullH1,arrayGreenDayBearH1,m_MA_960_15);

   arrayGreenDayBearM5 = new CArrayGreenDayBear(GetBB_120_M5(),&_ATR,4,4,25,clrGreen,"GreenDay",InpIsDrawWaveM5,2);
   arrayGreenDayBullM5 = new CArrayGreenDayBull(GetBB_120_M5(),&_ATR,4,4,25,clrGreen,"GreenDay",InpIsDrawWaveM5,2);
   arrayWaveBullM5 = new CArrayRedBull_M5_120_MediumVol(arrayGreenDayBullM5,arrayGreenDayBearM5,GetMA_240_M5());
   arrayWaveBearM5 = new CArrayRedBear_M5_120_MediumVol(arrayGreenDayBearM5,arrayGreenDayBullM5,GetMA_240_M5());

   arrayGreenDayBearM1 = new CArrayGreenDayBear(GetBB_120_M1(),&_ATR,4,4,15,clrGreen,"GreenDayM1",InpIsDrawWaveM1,2);
   arrayGreenDayBullM1 = new CArrayGreenDayBull(GetBB_120_M1(),&_ATR,4,4,15,clrGreen,"GreenDayM1",InpIsDrawWaveM1,2);
   arrayWaveBullM1 = new CArrayRedBull_M1_120_MediumVol(arrayGreenDayBullM1,arrayGreenDayBearM1,GetMA_240_M1());
   arrayWaveBearM1 = new CArrayRedBear_M1_120_MediumVol(arrayGreenDayBearM1,arrayGreenDayBullM1,GetMA_240_M1());

   arrayGreenDayBearM30 = new CArrayGreenDayBear(GetBB_480_M30(),&_ATR,8,8,60,clrGreen,"GreenDayM30",InpIsDrawWaveM30,2);
   arrayGreenDayBullM30 = new CArrayGreenDayBull(GetBB_480_M30(),&_ATR,8,8,60,clrGreen,"GreenDayM30",InpIsDrawWaveM30,2);
   arrayWaveBullM30 = new CArrayRedBull_M30_120_MediumVol(arrayGreenDayBullM30,arrayGreenDayBearM30,GetMA_480_M15());
   arrayWaveBearM30 = new CArrayRedBear_M30_120_MediumVol(arrayGreenDayBearM30,arrayGreenDayBullM30,GetMA_480_M15());

   GraphicsSettingsStruct gssOrange;
   gssOrange._isDraw = InpIsDrawWaveM15;
   gssOrange._widthDraw = 3;
   gssOrange._objname = "Orange";
   gssOrange._colorDraw = clrDarkOrange;
   arrayOrangeBull = new CArrayOrangeBull_M15_120_HighVol(gssOrange, m_BB, m_BB_480_M15);
   arrayOrangeBear = new CArrayOrangeBear_M15_120_HighVol(gssOrange, m_BB, m_BB_480_M15);

   gssOrange._isDraw = InpIsDrawWaveM5;
   gssOrange._widthDraw = 3;
   gssOrange._objname = "OrangeM5";
   gssOrange._colorDraw = clrDarkOrange;
   arrayOrangeBullM5 = new CArrayOrangeBull_M5_120_HighVol(gssOrange, GetBB_120_M5(), GetBB_360_M5());
   arrayOrangeBearM5 = new CArrayOrangeBear_M5_120_HighVol(gssOrange, GetBB_120_M5(), GetBB_360_M5());

   gssOrange._isDraw = InpIsDrawWaveM30;
   gssOrange._widthDraw = 3;
   gssOrange._objname = "OrangeM30";
   gssOrange._colorDraw = clrDarkOrange;
   arrayOrangeBullM30 = new CArrayOrangeBull_M30_120_HighVol(gssOrange, GetBB_120_M30(), GetBB_480_M30());
   arrayOrangeBearM30 = new CArrayOrangeBear_M30_120_HighVol(gssOrange, GetBB_120_M30(), GetBB_480_M30());

   gssOrange._isDraw = InpIsDrawWaveM1;
   gssOrange._widthDraw = 3;
   gssOrange._objname = "OrangeM1";
   gssOrange._colorDraw = clrDarkOrange;
   arrayOrangeBullM1 = new CArrayOrangeBull_M1_120_HighVol(gssOrange, GetBB_120_M1(), GetBB_360_M1());
   arrayOrangeBearM1 = new CArrayOrangeBear_M1_120_HighVol(gssOrange, GetBB_120_M1(), GetBB_360_M1());

   GraphicsSettingsStruct gssPurple;
   gssPurple._isDraw = InpIsDrawWaveM15;
   gssPurple._widthDraw = 2;
   gssPurple._objname = "Purple";
   gssPurple._colorDraw = clrPurple;
   _arrayPurpleBear = new CArrayPurpleBear_M15_120_HighVol(gssPurple,m_BB);
   _arrayPurpleBull = new CArrayPurpleBull_M15_120_HighVol(gssPurple,m_BB);

   gssPurple._isDraw = InpIsDrawWaveM5;
   gssPurple._widthDraw = 2;
   gssPurple._objname = "PurpleM5";
   gssPurple._colorDraw = clrPurple;
   _arrayPurpleBearM5 = new CArrayPurpleBear_M5_120_HighVol(gssPurple,GetBB_120_M5());
   _arrayPurpleBullM5 = new CArrayPurpleBull_M5_120_HighVol(gssPurple,GetBB_120_M5());

   gssPurple._isDraw = InpIsDrawWaveM30;
   gssPurple._widthDraw = 2;
   gssPurple._objname = "PurpleM30";
   gssPurple._colorDraw = clrPurple;
   _arrayPurpleBearM30 = new CArrayPurpleBear_M30_120_HighVol(gssPurple,GetBB_120_M30());
   _arrayPurpleBullM30 = new CArrayPurpleBull_M30_120_HighVol(gssPurple,GetBB_120_M30());

   gssPurple._isDraw = InpIsDrawWaveM1;
   gssPurple._widthDraw = 2;
   gssPurple._objname = "PurpleM1";
   gssPurple._colorDraw = clrPurple;
   _arrayPurpleBearM1 = new CArrayPurpleBear_M1_120_HighVol(gssPurple,GetBB_120_M1());
   _arrayPurpleBullM1 = new CArrayPurpleBull_M1_120_HighVol(gssPurple,GetBB_120_M1());
}
