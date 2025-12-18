#include <Arrays\ArrayObj.mqh>
#include "Node.mqh"

class CTree:public CObject
{
   public: CArrayObj _nodes;
   public: void AddNode(int splitVar, double splitCodePred, int leftNode, int rightNode, double prediction);
   public: virtual double Predict(double &var[]);
   //CTree();
};


void CTree::AddNode(int splitVar, double splitCodePred, int leftNode, int rightNode, double prediction)
{
   _nodes.Add(new CNode(splitVar,splitCodePred,leftNode,rightNode,prediction));
}


double CTree::Predict(double &var[])
{
   CNode* currentNode = (CNode*) _nodes.At(0);

   while(currentNode._splitVar != -1)
   {
      if(var[currentNode._splitVar] < currentNode._splitCodePred)
         currentNode = (CNode*) _nodes.At(currentNode._leftNode);
      else
         currentNode = (CNode*) _nodes.At(currentNode._rightNode);
   }

   return currentNode._prediction;
}

//CTree::CTree(void)
//{
//   
//
//}


