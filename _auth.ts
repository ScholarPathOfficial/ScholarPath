import {NextResponse} from "next/server";
import {createClient} from "@supabase/supabase-js";
export async function authorize(req:Request){
 const token=req.headers.get("authorization")?.replace(/^Bearer\s+/i,"");
 if(!token)return {error:NextResponse.json({error:"Sign-in required."},{status:401})};
 const client=createClient(process.env.NEXT_PUBLIC_SUPABASE_URL!,process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,{global:{headers:{Authorization:`Bearer ${token}`}}});
 const {data:{user},error}=await client.auth.getUser(token);
 if(error||!user)return {error:NextResponse.json({error:"Invalid session."},{status:401})};
 const allowed=(process.env.ADMIN_EMAIL||"").toLowerCase();
 if(!allowed||user.email?.toLowerCase()!==allowed)return {error:NextResponse.json({error:"Administrator access denied."},{status:403})};
 const {data:assurance}=await client.auth.mfa.getAuthenticatorAssuranceLevel();
 if(assurance.currentLevel!=="aal2")return {error:NextResponse.json({error:"Verified two-factor authentication is required."},{status:403})};
 return {user};
}