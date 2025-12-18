#include <Arrays\ArrayString.mqh>

class CElementCurrency: public CObject
{
   public: CElementCurrency(string key);
   public: void Calculation(double resultDeal);

   public: string _currKey;
   public: double _summPlus;
   public: double _summMinus;
   public: double _countPlus;
   public: double _countMinus;
};


CElementCurrency::CElementCurrency(string key)
{
   _currKey = key;
   _summPlus = 0;
   _summMinus = 0;
   _countPlus = 0;
   _countMinus = 0;
};


void CElementCurrency::Calculation(double resultDeal)
{
      if(resultDeal > 0)
      {
         _summPlus += resultDeal;
         _countPlus += 1;
      }
      else if(resultDeal < 0)
      {
         _summMinus += resultDeal;
         _countMinus += 1;
      }
};


class CArrCurrency: public CArrayObj
{
   protected: CElementCurrency *AtCurr(const int index) const{return At(index);};
   protected: bool Add(string key){return Add(new CElementCurrency(key));};
   public: void AddDeal(string dealSymbol,double resDeal);
   public: string ResultToString();
   public: int SearchKeyIndex(string key);
};


int CArrCurrency::SearchKeyIndex(string key)
{
   for(int i = 0; i < Total(); i++)
   {
      if(key == AtCurr(i)._currKey)
      {
         return i;
      }
   }
   return -1;
};


void CArrCurrency::AddDeal(string dealSymbol,double resDeal)
{
   int index = SearchKeyIndex(dealSymbol);
   if(index != -1)
   {
      AtCurr(index).Calculation(resDeal);
   }
   else
   {
      Add(dealSymbol);
      int indexNew = SearchKeyIndex(dealSymbol);
      AtCurr(indexNew).Calculation(resDeal);
   };
}


string CArrCurrency::ResultToString()
{
   string result = "";
   double subSummPlus = 0;
   double subSummMinus = 0;
   double subCountPlus = 0;
   double subCountMinus = 0;

   for(int i = 0; i < Total(); i++)
   {
      double valueSummPlus = AtCurr(i)._summPlus;
      double valueCountPlus = AtCurr(i)._countPlus;
      double valueSummMinus = AtCurr(i)._summMinus;
      double valueCountMinus = AtCurr(i)._countMinus;
      string valueKey = AtCurr(i)._currKey;

      subSummPlus += valueSummPlus;
      subSummMinus += valueSummMinus;
      subCountPlus += valueCountPlus;
      subCountMinus += valueCountMinus;
      result += "\t\t" + valueKey + " : " + DoubleToString(valueSummPlus + valueSummMinus,2) + " " + DoubleToString(valueCountPlus + valueCountMinus,0) + "\t\t" + DoubleToString(valueSummPlus,2) + " " + DoubleToString(valueCountPlus,0) + "\t\t" + DoubleToString(valueSummMinus,2) + " " + DoubleToString(valueCountMinus,0) + "\n";
   }

   result = " : " + DoubleToString(subSummPlus + subSummMinus,2) + " Count : " + DoubleToString(subCountPlus + subCountMinus,0)
    + "\n\tSummPlus : " + DoubleToString(subSummPlus,2) + " CountPlus : " + DoubleToString(subCountPlus,0) +  "\n\tSummMinus : " + DoubleToString(subSummMinus,2) + " CountMinus : " + DoubleToString(subCountMinus,0) + "\n" + result + "\n";

   return result;
};
