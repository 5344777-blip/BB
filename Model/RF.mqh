#include <Arrays\List.mqh>
#include "Model.mqh"

class CRF : public CModel
{
   public: CRF(string data);
   public: virtual double Predict(double &var[]);
   public: virtual double PredictRegr(double &var[]);
};


double CRF::Predict(double &var[])
{
   double resultMinus = 0;
   double resultPlus = 0;

   CTree* currentTree = (CTree*)GetFirstNode();

   while(currentTree != NULL)
   {
      if(int(currentTree.Predict(var)) == 1)
         resultMinus++;

      if(int(currentTree.Predict(var)) == 2)
         resultPlus++;

      currentTree = (CTree*)GetNextNode();
   }

   return resultPlus / (resultPlus + resultMinus);
}

CRF::CRF(string data)
{
   int posCursor = StringFind(data,"\r\n\r\n",0);
   string stringNumberBar = StringSubstr(data,0,posCursor);
   int posCursorNumberVar = 0;
   while(posCursorNumberVar != -1)
   {
      int numberVar = (int)StringToInteger(StringSubstr(stringNumberBar,posCursorNumberVar,StringFind(stringNumberBar," ",posCursorNumberVar) - posCursorNumberVar));
      ArrayResize(_arrayNumbersBar,ArraySize(_arrayNumbersBar) + 1);
      _arrayNumbersBar[ArraySize(_arrayNumbersBar) - 1] = numberVar;
      posCursorNumberVar = StringFind(stringNumberBar," ",posCursorNumberVar);
      posCursorNumberVar = posCursorNumberVar > 0 ? posCursorNumberVar + 1 : posCursorNumberVar;
   }
   posCursor += 4;


   string stringTarget = StringSubstr(data,posCursor,StringFind(data,"\r\n\r\n",posCursor) - posCursor);
   _valueTarget = (int)StringToInteger(stringTarget);
   posCursor = StringFind(data,"\r\n\r\n",posCursor) + 4;


   string stringNumberVar = StringSubstr(data,posCursor,StringFind(data,"\r\n",posCursor) - posCursor);
   posCursorNumberVar = 0;
   while(posCursorNumberVar != -1)
   {
      int numberVar = (int)StringToInteger(StringSubstr(stringNumberVar,posCursorNumberVar,StringFind(stringNumberVar," ",posCursorNumberVar) - posCursorNumberVar));
      ArrayResize(_arrayNumberVar,ArraySize(_arrayNumberVar) + 1);
      _arrayNumberVar[ArraySize(_arrayNumberVar) - 1] = numberVar;
      posCursorNumberVar = StringFind(stringNumberVar," ",posCursorNumberVar);
      posCursorNumberVar = posCursorNumberVar > 0 ? posCursorNumberVar + 1 : posCursorNumberVar;
   }
   posCursor = StringFind(data,"\r\n",posCursor) + 2;


   stringNumberVar = StringSubstr(data,posCursor,StringFind(data,"\r\n",posCursor) - posCursor);
   posCursorNumberVar = 0;
   while(posCursorNumberVar != -1)
   {
      double meanVar = StringToDouble(StringSubstr(stringNumberVar,posCursorNumberVar,StringFind(stringNumberVar," ",posCursorNumberVar) - posCursorNumberVar));
      ArrayResize(_arrayMeanVar,ArraySize(_arrayMeanVar) + 1);
      _arrayMeanVar[ArraySize(_arrayMeanVar) - 1] = meanVar;
      posCursorNumberVar = StringFind(stringNumberVar," ",posCursorNumberVar);
      posCursorNumberVar = posCursorNumberVar > 0 ? posCursorNumberVar + 1 : posCursorNumberVar;
   }
   posCursor = StringFind(data,"\r\n",posCursor) + 2;


   stringNumberVar = StringSubstr(data,posCursor,StringFind(data,"\r\n\r\n",posCursor) - posCursor);
   posCursorNumberVar = 0;
   while(posCursorNumberVar != -1)
   {
      double medianVar = StringToDouble(StringSubstr(stringNumberVar,posCursorNumberVar,StringFind(stringNumberVar," ",posCursorNumberVar) - posCursorNumberVar));
      ArrayResize(_arrayMedianVar,ArraySize(_arrayMedianVar) + 1);
      _arrayMedianVar[ArraySize(_arrayMedianVar) - 1] = medianVar;
      posCursorNumberVar = StringFind(stringNumberVar," ",posCursorNumberVar);
      posCursorNumberVar = posCursorNumberVar > 0 ? posCursorNumberVar + 1 : posCursorNumberVar;
   }
   posCursor = StringFind(data,"\r\n\r\n",posCursor) + 4;


   string stringTresholds = StringSubstr(data,posCursor,StringFind(data,"\r\n\r\n",posCursor) - posCursor);
   string result[];
   StringSplit(stringTresholds,StringGetCharacter(" ",0),result);
   _tresholdStart = StringToDouble(result[0]);
   _tresholdFinish = StringToDouble(result[1]);
   posCursor = StringFind(data,"\r\n\r\n",posCursor) + 4;


   CTree* lastTree;

   while(posCursor != -1)
   {
      string stringLastTree = StringSubstr(data,posCursor,StringFind(data,"\r\n\r\n",posCursor) - posCursor);
      int posCursorTree = 0;
      Add(new CTree());
      lastTree = (CTree*) GetLastNode();
      while(posCursorTree != -1)
      {
         string stringNode = StringSubstr(stringLastTree,posCursorTree,StringFind(stringLastTree,"\r\n",posCursorTree) - posCursorTree);

         int posCursorNode = 0;
         int splitVar = (int)StringToInteger(StringSubstr(stringNode,posCursorNode,StringFind(stringNode," ",posCursorNode) - posCursorNode));
         posCursorNode = StringFind(stringNode," ",posCursorNode) + 1;
         double splitCodePred = StringToDouble(StringSubstr(stringNode,posCursorNode,StringFind(stringNode," ",posCursorNode) - posCursorNode));
         posCursorNode = StringFind(stringNode," ",posCursorNode) + 1;
         int leftNode = (int)StringToInteger(StringSubstr(stringNode,posCursorNode,StringFind(stringNode," ",posCursorNode) - posCursorNode));
         posCursorNode = StringFind(stringNode," ",posCursorNode) + 1;
         int rightNode = (int)StringToInteger(StringSubstr(stringNode,posCursorNode,StringFind(stringNode," ",posCursorNode) - posCursorNode));
         posCursorNode = StringFind(stringNode," ",posCursorNode) + 1;
         double prediction = StringToDouble(StringSubstr(stringNode,posCursorNode,StringFind(stringNode," ",posCursorNode) - posCursorNode));

         lastTree.AddNode(splitVar,splitCodePred,leftNode,rightNode,prediction);

         posCursorTree = StringFind(stringLastTree,"\r\n",posCursorTree);
         posCursorTree = posCursorTree > 0 ? posCursorTree + 2  : posCursorTree;
      }
      posCursor = StringFind(data,"\r\n\r\n",posCursor);
      posCursor = posCursor > 0 ? posCursor + 4  : posCursor;
   }
}


double CRF::PredictRegr(double &var[])
{
   double result = 0;
   double count = 0;
   double sum = 0;

   CTree* currentTree = (CTree*)GetFirstNode();

   while(currentTree != NULL)
   {
      result = currentTree.Predict(var);
      sum += result;
      currentTree = (CTree*)GetNextNode();
      count++;
   }

   return (sum/count);
}
