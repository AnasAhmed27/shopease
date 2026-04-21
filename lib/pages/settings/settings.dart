import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shopease/provider/theme_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {

    final themeProvider = Provider.of<ThemeProvider>(context, listen: true);

    List<SettingModel> settingOptions =[
      SettingModel(
        title: "Dark Mode", 
        trailing: Transform.scale(
          scale: 0.75,
          child: Switch(
            
            value: themeProvider.isDarkMode, 
            onChanged: (value) {
              themeProvider.toggleTheme();
            },
          ),
        ),
        onTap: (){}
      ),

      SettingModel(
        title: "Contact us", 
        trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20.sp, color: Colors.grey.shade400,),
        onTap: (){}
      )

      ,

       SettingModel(
        title: "Help", 
        trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20.sp, color: Colors.grey.shade400,),
        onTap: (){}
      ),


       SettingModel(
        title: "Terms and conditions", 
        trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20.sp, color: Colors.grey.shade400,),
        onTap: (){}
      ),


       SettingModel(
        title: "Privacy and policy", 
        trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20.sp, color: Colors.grey.shade400,),
        onTap: (){}
      )
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings")
      ),

      body: ListView.builder(
        itemCount: settingOptions.length,
        itemBuilder: (context, index) {
          return ListTile(
                        iconColor: Theme.of(context).iconTheme.color,
                        
                        onTap: settingOptions[index].onTap,
                        splashColor: Colors.transparent,
                        
                        title: Text( settingOptions[index].title ),
                        trailing: settingOptions[index].trailing
                      );
        },
      )
    );
  }
}



class SettingModel{
  String title;
  Widget? trailing;
  VoidCallback onTap;

  SettingModel({
    required this.title,
    this.trailing,
    required this.onTap
  });
}