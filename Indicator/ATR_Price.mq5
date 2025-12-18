#property indicator_separate_window
#property indicator_buffers 5
#property indicator_plots 1
#property indicator_label1 "ATR_Price"
#property indicator_type1 DRAW_LINE
#property indicator_color1 clrLightBlue
#property indicator_style1 STYLE_SOLID
#property indicator_width1 2


input int ATRFastPeriod = 1;
input int ATR_5_Period = 5;
input int ATRSlowPeriod = 10;
input int ATRSuperSlowPeriod = 50;


double ATRBuffer[];
double ATR_5_Buffer[];
double FastBuffer[];
double SlowBuffer[];
double SuperSlowBuffer[];

int fatr_h, satr_h, ssatr_h,atr5_h;


int OnInit()
{
   SetIndexBuffer(0, ATRBuffer, INDICATOR_DATA);
   SetIndexBuffer(1, FastBuffer, INDICATOR_CALCULATIONS);
   SetIndexBuffer(2, SlowBuffer, INDICATOR_CALCULATIONS);
   SetIndexBuffer(3, SuperSlowBuffer, INDICATOR_CALCULATIONS);
   SetIndexBuffer(4, ATR_5_Buffer, INDICATOR_CALCULATIONS);

   PlotIndexSetInteger(0, PLOT_DRAW_BEGIN, ATRSuperSlowPeriod);

   ArraySetAsSeries(ATRBuffer, true);
   ArraySetAsSeries(FastBuffer, true);
   ArraySetAsSeries(SlowBuffer, true);
   ArraySetAsSeries(SuperSlowBuffer, true);
   ArraySetAsSeries(ATR_5_Buffer, true);

   ResetLastError();
   fatr_h = iATR(_Symbol, PERIOD_CURRENT,ATRFastPeriod);
   if(fatr_h == INVALID_HANDLE)
   {
      Print("Не удалось инициализировать индикатор ATR FastPeriod!");
      return INIT_FAILED;
   }

   satr_h = iATR(_Symbol, PERIOD_CURRENT,ATRSlowPeriod);
   if(satr_h == INVALID_HANDLE)
   {
      Print("Не удалось инициализировать индикатор ATR SlowPeriod!");
      return INIT_FAILED;
   }

   ssatr_h = iATR(_Symbol, PERIOD_CURRENT,ATRSuperSlowPeriod);
   if(ssatr_h == INVALID_HANDLE)
   {
      Print("Не удалось инициализировать индикатор ATR SuperSlowPerio!");
      return INIT_FAILED;
   }

   atr5_h = iATR(_Symbol, PERIOD_CURRENT,ATR_5_Period);
   if(atr5_h == INVALID_HANDLE)
   {
      Print("Не удалось инициализировать индикатор ATR ATR_5_Period!");
      return INIT_FAILED;
   }
   
   return INIT_SUCCEEDED ;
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
   ArraySetAsSeries(low, true);
   ArraySetAsSeries(close, true);
   ArraySetAsSeries(high, true);
   ArraySetAsSeries(open, true);
   ArraySetAsSeries(time, true);

   int limit = rates_total - prev_calculated;
   if(prev_calculated == 0)
      limit = rates_total - ATRSuperSlowPeriod;

   int count = (limit > 1 ? rates_total : 1);

   if(CopyBuffer(fatr_h, 0, 0, count, FastBuffer) != count)
      return 0;

   if(CopyBuffer(satr_h, 0, 0, count, SlowBuffer) != count)
      return 0;

   if(CopyBuffer(ssatr_h, 0, 0, count, SuperSlowBuffer) != count)
      return 0;

   if(CopyBuffer(atr5_h, 0, 0, count, ATR_5_Buffer) != count)
      return 0;

   for(int i = limit; i >= 0; i--)
   {
      MqlDateTime str1  = {};
      TimeToStruct(time[i],str1);
      if(str1.day_of_week == 0 || str1.day_of_week == 6)
      {
         ATRBuffer[i] = ATRBuffer[i + 1];
      }
      else
      {
         double max_for_5D_ATR_1 = 0;
         int indexArray[5];
         ArrayInitialize(indexArray,-1);
         int k = 0;
         int j = 0;
         while(k < 5)
         {
            MqlDateTime str2  = {};
            TimeToStruct(time[i + j],str2);
            if(str2.day_of_week != 0 && str2.day_of_week != 6)
            {
               indexArray[k] = i + j;
               k++;
            }
            j++;
         }
         for(int j = 0; j < 5; j++)
         {
            if(FastBuffer[indexArray[j]] > max_for_5D_ATR_1)
               max_for_5D_ATR_1 = FastBuffer[indexArray[j]];
         }

         double price_weighted_3 = ((close[indexArray[1]] + high[indexArray[1]] + low[indexArray[1]]) / 3);

         if((max_for_5D_ATR_1 > 2.5 * SuperSlowBuffer[i]) || (ATR_5_Buffer[i] > 1.5 * SlowBuffer[i]))
            ATRBuffer[i]  = 100 * ((2 * FastBuffer[i] + 1.5 * FastBuffer[indexArray[1]] + 1.5 * FastBuffer[indexArray[2]] + ATR_5_Buffer[i] + ATR_5_Buffer[indexArray[1]] + ATR_5_Buffer[indexArray[2]] + SlowBuffer[indexArray[2]]) / 9 / price_weighted_3);
         else
            ATRBuffer[i] = 100 * (((2 * FastBuffer[i] + FastBuffer[indexArray[1]] + FastBuffer[indexArray[2]]) + 2 * ATR_5_Buffer[indexArray[2]] + 2 * (SlowBuffer[i] + SlowBuffer[indexArray[2]] + SlowBuffer[indexArray[4]]) + 3 * SuperSlowBuffer[i]) / 15 / price_weighted_3);
      }
   }

   return rates_total;
}
