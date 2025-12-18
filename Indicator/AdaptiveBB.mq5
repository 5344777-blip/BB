#resource "ATR_Price.ex5"
#property tester_indicator "::ATR_Price.ex5"

#property indicator_chart_window
#property indicator_buffers 4
#property indicator_plots 3

#property indicator_type1 DRAW_COLOR_LINE
#property indicator_label1 "Bands middle"

#property indicator_type2 DRAW_LINE
#property indicator_color2 LightSeaGreen
#property indicator_label2 "Bands upper"

#property indicator_type3 DRAW_LINE
#property indicator_color3 LightSeaGreen
#property indicator_label3 "Bands lower"

input group "Bands"
input int InpBandsPeriodFast = 100;
input int InpBandsPeriodSlow = 120;
input int InpBandsShift = 0;
input double InpBandsDeviations = 2.0;

input group "DrawMiddle"
input color InpColorMiddleFast = clrAliceBlue;
input color InpColorMiddleSlow = clrAqua;
input int InpWidth = 1;

input group "Threshold"
input double InpThreshold = 6;

input group "ATR"
input int InpATRFast = 1;
input int InpATR5Period = 5;
input int InpATRSlow = 10;
input int InpATRSupSlow = 50;

double ExtMLBuffer[];
double ExtTLBuffer[];
double ExtBLBuffer[];

double ColorLineColors[];

int BB_FastHandler;
int BB_SlowHandler;
int atrHandler;

void OnInit()
{
   BB_FastHandler = iBands(_Symbol, PERIOD_CURRENT, InpBandsPeriodFast, 0, InpBandsDeviations, PRICE_CLOSE);
   BB_SlowHandler = iBands(_Symbol, PERIOD_CURRENT, InpBandsPeriodSlow, 0, InpBandsDeviations, PRICE_CLOSE);

   MqlParam parameter[5];
   parameter[0].type = TYPE_STRING;
   parameter[0].string_value = "::ATR_Price.ex5";
   parameter[1].type=TYPE_INT;
   parameter[1].integer_value = InpATRFast;
   parameter[2].type = TYPE_INT;
   parameter[2].integer_value = InpATR5Period;
   parameter[3].type = TYPE_INT;
   parameter[3].integer_value = InpATRSlow;
   parameter[4].type = TYPE_INT;
   parameter[4].integer_value = InpATRSupSlow;

   atrHandler =  IndicatorCreate(_Symbol, PERIOD_D1, IND_CUSTOM, 5, parameter);

   SetIndexBuffer(0, ExtMLBuffer, INDICATOR_DATA);
   SetIndexBuffer(1, ColorLineColors, INDICATOR_COLOR_INDEX);
   SetIndexBuffer(2, ExtTLBuffer, INDICATOR_DATA);
   SetIndexBuffer(3, ExtBLBuffer, INDICATOR_DATA);

   PlotIndexSetString(0, PLOT_LABEL, "Bands Middle");
   PlotIndexSetString(1, PLOT_LABEL, "Bands Upper");
   PlotIndexSetString(2, PLOT_LABEL, "Bands Lower");

   PlotIndexSetInteger(0, PLOT_DRAW_BEGIN, InpBandsPeriodSlow - 1);
   PlotIndexSetInteger(1, PLOT_DRAW_BEGIN, InpBandsPeriodSlow - 1);
   PlotIndexSetInteger(2, PLOT_DRAW_BEGIN, InpBandsPeriodSlow - 1);

   PlotIndexSetInteger (0,PLOT_LINE_WIDTH,InpWidth);
   PlotIndexSetInteger (1,PLOT_LINE_WIDTH,InpWidth);
   PlotIndexSetInteger (2,PLOT_LINE_WIDTH,InpWidth);

   PlotIndexSetInteger(0,PLOT_COLOR_INDEXES, 2);
   PlotIndexSetInteger(0,PLOT_LINE_COLOR, 0, InpColorMiddleFast);
   PlotIndexSetInteger(0,PLOT_LINE_COLOR, 1, InpColorMiddleSlow);

   IndicatorSetString(INDICATOR_SHORTNAME, "Adaptive Bollinger");

   IndicatorSetInteger(INDICATOR_DIGITS, _Digits+1);

   ArraySetAsSeries(ExtMLBuffer, true);
   ArraySetAsSeries(ColorLineColors, true);
   ArraySetAsSeries(ExtTLBuffer, true);
   ArraySetAsSeries(ExtBLBuffer, true);
}

int OnCalculate(const int rates_total,
                const int prev_calculated,
                const datetime &time[],
                const double &open[],
                const double &high[],
                const double &low[],
                const double &close[],
                const long &tick_volume[],
                const long &volume[],
                const int &spread[])
{
   int limit = rates_total - prev_calculated;

   if(prev_calculated == 0)
   {
      limit = rates_total - 1;
   
      double buff[];
      ArraySetAsSeries(buff, true);
      int barsCalc;
      int copy;

      for(int i = 0; i < 100; i++)
      {
         barsCalc = BarsCalculated(atrHandler);
         if(barsCalc > 0)
            break;
         return 0;
         Sleep(50);
      }
      barsCalc = BarsCalculated(atrHandler);
      if(barsCalc < 0)
         return 0;

      copy = CopyBuffer(atrHandler, 0, 0, barsCalc, buff);
      if(copy == -1)
         return 0;


      for(int i = 0; i < 100; i++)
      {
         barsCalc = BarsCalculated(BB_FastHandler);
         if(barsCalc > 0)
            break;
            return 0;
         Sleep(50);
      }
      barsCalc = BarsCalculated(BB_FastHandler);
      if(barsCalc < 0)
         return 0;

      copy = CopyBuffer(BB_FastHandler, 0, 0, barsCalc, buff);
      if(copy == -1)
         return 0;


      for(int i = 0; i < 100; i++) 
      {
         barsCalc = BarsCalculated(BB_SlowHandler);
         if(barsCalc > 0)
            break;
            return 0;
         Sleep(50);
      }
      barsCalc = BarsCalculated(BB_SlowHandler);
      if(barsCalc < 0)
         return 0;

      copy = CopyBuffer(BB_SlowHandler, 0, 0, barsCalc, buff);
      if(copy == -1)
         return 0;
   }

   double _buff[];
   ArraySetAsSeries(_buff, true);

   int pos = 0;
   if(prev_calculated > 1)
      pos = prev_calculated - 1;
   else
      pos = 0;

   for(int i = limit; i >= 0 && !IsStopped(); i--)
   {
      int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, PERIOD_CURRENT, i));

      if(shiftDay == BarsCalculated(atrHandler))
         continue;

      int bb = -1;
      
      double atrBuff[];
      int copy;
      copy = CopyBuffer(atrHandler, 0, shiftDay, 1, atrBuff);
      if(copy == -1)
         return 0;

      if(atrBuff[0] > InpThreshold)
      {
         bb = BB_FastHandler;
         ColorLineColors[i] = 0;
      }
      else
      {
         bb = BB_SlowHandler;
         ColorLineColors[i] = 1;
      }

      copy = CopyBuffer(bb,0,i,1,_buff);
      if(copy == -1)
         return 0;
      ExtMLBuffer[i] = _buff[0];

      copy = CopyBuffer(bb,1,i,1,_buff);
      if(copy == -1)
         return 0;
      ExtTLBuffer[i] = _buff[0];

      copy = CopyBuffer(bb,2,i,1,_buff);
      if(copy == -1)
         return 0;
      ExtBLBuffer[i] = _buff[0];
   }
   return(rates_total);
}
