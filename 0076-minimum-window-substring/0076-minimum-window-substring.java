class Solution {
    public String minWindow(String s, String t) {
        
         if(s.length() == 0 || t.length() == 0 || s.length() < t.length()){
            return "";
        }
        Map<Character, Integer> mapT = new HashMap<>();

        for(char c: t.toCharArray()){
            mapT.put(c,mapT.getOrDefault(c,0)+1);
        }

        Map<Character, Integer> substringmap = new HashMap<>();

        int l=0,r=0;
        int required = mapT.size();
        int create = 0;
        int[] arr = {-1,0,0};

        while(r<s.length()){
            char c = s.charAt(r);
            substringmap.put(c,substringmap.getOrDefault(c,0)+1);
            if(mapT.containsKey(c) && substringmap.get(c).intValue() == mapT.get(c).intValue()){
                create++;
            }

            while( l <= r && required == create ){
                char ch = s.charAt(l);

                if(arr[0] == -1 || arr[0] >= r-l +1){
                    arr[0] = r-l+1;
                    arr[1]=l;
                    arr[2]=r;
                }
                substringmap.put(ch,substringmap.get(ch)-1);
                if(mapT.containsKey(ch) && substringmap.get(ch).intValue() < mapT.get(ch).intValue()){
                    create--;
                }
                l++;
            }

            r++;
        }

        if(arr[0] == -1) return "";
        return s.substring(arr[1],arr[2]+1);
    }
}