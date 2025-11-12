import 'dart:convert';

import 'package:assignmentoraxtech/Models/UserModels.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'Provider/ListsProvider.dart';
class Services {
   static const String ServerApi="https://jsonplaceholder.typicode.com/posts";
   static const String AvatarApi="https://avatar.iran.liara.run/public";
//final provider =Provider.of<Listsprovider>(context,listen: false);
   Future<List<dynamic>?>getPosts()async{
      print("post");
      try{
         final messageRes= await http.get(Uri.parse(ServerApi),headers: {
            'Accept': 'application/json',
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Safari/537.36'

         });
         if(messageRes.statusCode==200){
            var data=jsonDecode(messageRes.body);
        //    print(data);
            return data;
         }
      }
      catch(e){
         print(e.toString());
         return null;
      }
      return null;
   }
}