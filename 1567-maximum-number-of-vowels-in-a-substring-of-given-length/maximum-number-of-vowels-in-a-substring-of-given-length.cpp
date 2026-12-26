class Solution {
public:
    int maxVowels(string s, int k) {
        int n=s.size();
        string v="aeiou";
        int count=0;
        for(int i=0;i<k;i++){
          if(v.contains(s[i])){
            count++;
          }
        
        }
        int tc=count;
        for(int j=k;j<n;j++){
            if(v.contains(s[j])){
            count++;
            }
            if(v.contains(s[j-k])){
                count--;
            }
            tc=max(tc,count);
        }
        return tc;
        
    }
};