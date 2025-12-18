#property indicator_chart_window
#property indicator_buffers 8
#property indicator_plots   0

double Open[];
double High[];
double Low[];
double Close[];
double ShadeHigh[];
double BodySize[];
double ShadeLow[];
double BodySizeHL[];



void OnInit()
{
   SetIndexBuffer(0,Open,INDICATOR_CALCULATIONS);
   //PlotIndexSetString(0,PLOT_LABEL,"Open");
   ArraySetAsSeries(Open,true);

   SetIndexBuffer(1,High,INDICATOR_CALCULATIONS);
   //PlotIndexSetString(1,PLOT_LABEL,"High");
   ArraySetAsSeries(Open,true);
   
   SetIndexBuffer(2,Low,INDICATOR_CALCULATIONS);
   //PlotIndexSetString(2,PLOT_LABEL,"Low");
   ArraySetAsSeries(Open,true);

   SetIndexBuffer(3,Close,INDICATOR_CALCULATIONS);
   //PlotIndexSetString(3,PLOT_LABEL,"Close");
   ArraySetAsSeries(Open,true);

   SetIndexBuffer(4,ShadeHigh,INDICATOR_CALCULATIONS);
   //PlotIndexSetString(4,PLOT_LABEL,"ShadeHigh");
   ArraySetAsSeries(Open,true);

   SetIndexBuffer(5,BodySize,INDICATOR_CALCULATIONS);
   //PlotIndexSetString(5,PLOT_LABEL,"BodySize");
   ArraySetAsSeries(Open,true);


   SetIndexBuffer(6,ShadeLow,INDICATOR_CALCULATIONS);
   //PlotIndexSetString(6,PLOT_LABEL,"ShadeLow");
   ArraySetAsSeries(Open,true);

   SetIndexBuffer(7,BodySizeHL,INDICATOR_CALCULATIONS);

   IndicatorSetString(INDICATOR_SHORTNAME,"BarInfo");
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
   if(prev_calculated == 0)
   {
      ArrayInitialize(Open,0);
      ArrayInitialize(High,0);
      ArrayInitialize(Low,0);
      ArrayInitialize(Close,0);
      ArrayInitialize(ShadeHigh,0);
      ArrayInitialize(BodySize,0);
      ArrayInitialize(ShadeLow,0);
      ArrayInitialize(BodySizeHL,0);
   }



   int pos = prev_calculated > 1 ? prev_calculated - 1 : 0;

   for(int i = pos; i < rates_total; i++)
   {
      Open[i] = open[i];
      High[i] = high[i];
      Low[i] = low[i];
      Close[i] = close[i];

      if(Open[i] > Close[i])
      {
         ShadeHigh[i] = High[i] - Open[i];
         ShadeLow[i] = Close[i] - Low[i];
      }
      else
      {
         ShadeHigh[i] = High[i] - Close[i];
         ShadeLow[i] = Open[i] - Low[i];
      }
      BodySize[i] = MathAbs(Open[i] - Close[i]);
      BodySizeHL[i] = High[i] - Low[i];
   }

   return rates_total;
}
