#include <Object.mqh>

class CNode:public CObject
{
   public:CNode(int splitVar, double splitCodePred, int leftNode, int rightNode, double prediction);

   public: int _splitVar;
   public: double _splitCodePred;
   public: int _leftNode;
   public: int _rightNode;
   //private: int _missingNode;
   //private: double _errorReduction;
   //private: double _weight;
   public: double _prediction;
};


CNode::CNode(int splitVar, double splitCodePred, int leftNode, int rightNode, double prediction)
{
   _splitVar = splitVar;
   _splitCodePred = splitCodePred;
   _leftNode = leftNode;
   _rightNode = rightNode;
   //_missingNode = missingNode;
   //_errorReduction = errorReduction;
   //_weight = weight;
   _prediction = prediction;
}


