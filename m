Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE036606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 03:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PH5J2wCt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 518A210E0BB;
	Fri, 18 Dec 2026 03:45:36 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010065.outbound.protection.outlook.com [52.101.46.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 657B210E0BB
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 03:45:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e5dZ3IyyKbdQx9F3DosLrrQggRkfAUrJTF2zzsURB5fFu9EJ6CM8vFr6z9/DjjoTomYB+ZUui50Of6/JOmmYO2M26SUSQh9CuVAs/f/BB+JHhmjjcnRYkWEaE/xPi0T5MHNshMGbY7HzIXR+nqz3YYR/UtenYu4mm2MuUI6HZNgT4Sl6k9o56eUIYYrR94A98G4ebMGoQMkPuxwj7+L4J0iqV/SbJE5zEoY5cpdGOChtTdZDr2eyIMDzGnw/fbJCiekPbz8h6NYjh76pCXHrLvboBac9qBOtoEU8npNOzMJy3xTVBSBdmDXdKQlxw5ph5SdcdgpExbGIFO3VFnQkxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z7HWSRYi0JipXQLGl9ETZUtLko9mKfRxNbyXKtg811U=;
 b=DyMQzt0GMegGZQqcR+zn34pUYJ4xb6DYx5TDPVOEWuHH8CvUxd0XkJkGO6at9otvN3fxxS6Keq/cOBgeHkaRbgJAfD/N/8KRtDflkE4+OvcajURtO3DT1h2wg7ttMm0iMxHH1gTaUrL0+JrK3sABJHwNeD2quCG108xzx+mcIz0NFPsTPI/6FJXgKX2w8RKnLeuHtDpjop6Y6hOF6qWHU03GWcXawrQNpYvHsvV3oQ3cYNYlEmTyer3ZTnM+Bd6izbvnfvjYJxzlbzRUzI5Mu8H968d39U76jaEeZhnw3agEbOHYulRc/FVPpjwbzrojTcb5hSS6srjKKyHnIbjpYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z7HWSRYi0JipXQLGl9ETZUtLko9mKfRxNbyXKtg811U=;
 b=PH5J2wCtAtPPsZQl8fiSA6XnT2jxDxSpV7Miaqv8zFz66DweBZ/+nlJkZEe2zUny+MaWL8JWp25BiyIjL4vHFbvjhvPwrR50Mrh6DENnza3iyNsaXnsCzS4IZoUyRfGrNYmP3FD0WbzCO5vyvN913SAXNKwkOuvZoKH15B30b20=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by SA1PR12MB8986.namprd12.prod.outlook.com (2603:10b6:806:375::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 03:45:27 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Fri, 18 Dec 2026
 03:45:27 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "Koenig, Christian" <Christian.Koenig@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Liu, Leo"
 <Leo.Liu@amd.com>, "Zhang, Boyuan" <Boyuan.Zhang@amd.com>, "Wu, David"
 <David.Wu3@amd.com>, "Cheng, Benjamin" <Benjamin.Cheng@amd.com>, "Yao,
 Yinjie" <Yinjie.Yao@amd.com>
Subject: RE: [PATCH v13 01/10] drm/amdgpu: skip unused entities in
 amdgpu_ctx_fini()
Thread-Topic: [PATCH v13 01/10] drm/amdgpu: skip unused entities in
 amdgpu_ctx_fini()
Thread-Index: AQHdjdn7RLop3XmBT0+QAfbvCElU6bdg/IcAgAEsDRA=
Date: Fri, 18 Dec 2026 03:45:27 +0000
Message-ID: <MN0PR12MB59780D821630D1422FB5E906955C2@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261217035138.1031171-1-ruijing.dong@amd.com>
 <20261217035138.1031171-2-ruijing.dong@amd.com>
 <358e0817-f858-4103-995d-74a7813e5f43@amd.com>
In-Reply-To: <358e0817-f858-4103-995d-74a7813e5f43@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-18T03:44:53.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|SA1PR12MB8986:EE_
x-ms-office365-filtering-correlation-id: cf13aabf-c46f-4e6c-2556-08df5cb95b00
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|38070700021|10067099003|260925022911599003|260925021911599003|260925021311599003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: 48Rl5KBUB0WdWR4aCGuHFPyR3nosNo61dykwzYtfvOeGJx2xSpkl95Fe9hJ3AeBd+jmvu54vI3YzQB24hyyTEBV24e2CbxaHMw06AlUXwdBG/Ee0tdNSXORiBNnqbAnJbsdTDNtzHifHPdr0YateM6fVIahEZm4cHLXEPgSMiGPE779Ial6lceXwHIxd9CGO9DfLe78iUgGluPkZQzgZnhULZoEhIWxxW/zgUGr4uvv0wQpPqhK0vCpDkeb2uQHjGVkXDKKosadX1TGJnF17fBBx+OqDwzufjY+K6uflqX7yD/7racuot3gqWgPupcDWqVsJGFJVzk5hbzAUkx8gbrbpUzzgS5PybCEJrPBygSttSK7nFKeDi7C/mV06UWcGY5wM+gDC2uVAOvaG/sp4YODbsNkEUk2KNasGtMslPeBYd3WHoecZOfKgtoH8QfKBYt0u1De70VPmi+GGpluUCslWUZR5xQ34/YytVGwJ21z7BCF6uh1uCRSqptJIIYAyCeuJ+dcB5ZHprT3lvy98arOWgoI45y4LRKTfV3kEbH/Iif0eJ0pC1bElleiRdXtyBECvCVBkxSPIi5cZcjijzOCFsIp9DP4cBvZWh87Fn+gsz+i/rInyKJfJ8cy21tDKb4R/w1R/Ia6ra6LuGmNnJsHWgrlz1qLUiIuIAGQ3jhn0q4Oacn9JpYJrIVDaHnwIeX0mLZnAI6aNVmXYzpBn8dtq64gA8f5haEwl5pcyGmY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NXc5bU5wRnVSQldQZXZ6VXZ6M3phOE1aYTVjVHR2Tm5KUS9JaTZNaXN0VXFs?=
 =?utf-8?B?RVJHakJoYW5STDNRSVVSTlc1dm9pWTZSSFdVN29Sek5rSEVBblZpMzNMVEky?=
 =?utf-8?B?T0hZWXlwTkxDUFNaT1VJSmt1TFhJQzgyTXlMVUNOd3ZUMG5uNWxyUWNSVlgx?=
 =?utf-8?B?d3JlUHMrYUxMOXVWdHlIYzB6K2RwV21WS2xuYzJ0L05hWk5lSldxY2gvZW5P?=
 =?utf-8?B?c1lHRFhta0x2eElyWEEyMlVteGIrZnhEdGcxVWdoNFB1Z1l2NzBacHhrYTRB?=
 =?utf-8?B?U0FqOGZtSjNBRW92dGJleWxIdncvSFUraUhhcGpUL3d4TVhsSy9QSUNIdUNV?=
 =?utf-8?B?ZXJQVHhxOEtVNHdSMHZxZ1NNblZUNlpEYmlqc1F1Y0wzUXNBZkg3cE9UcEJi?=
 =?utf-8?B?M0QxUVNjMk5SM3FFVWx1YXVRTTdpYWNSdDQ4UlBXdkcxNGJSTHFXUjVMQnhO?=
 =?utf-8?B?Ulg5Z2xFOW5rc1QrS0lxalZLVWlRSzQ0eXZxVm9VOVh2dCt4VEkvcWdKMlZX?=
 =?utf-8?B?eFBFOUpRTHExWloyaWYyMnNkamU4cVFPK2ZHOSs1VWF6ZVJTUkFnQTMxSlNU?=
 =?utf-8?B?YysvWEQ2QVdMNXZnYTNBdUx3Mm0xeC9Vd0M0L2tEcTBISnpZZzV3cmJ2c1VS?=
 =?utf-8?B?YTVBNU5uS0d4OGZ2SS94Ykh0RHphQVRRb3k4ZnlnQXVzRjZJd1VnaEdWRDFk?=
 =?utf-8?B?U3NUOFpRSmZ0ek9iaTR0dGEzOEdpT1NYSXhWVVcwaDhyeXI5amU2K2NFUGN1?=
 =?utf-8?B?UmNtSzhic09WMzJnVGoya3dsSjZHcVdMSiszbDVWVjJOOXEvTDl2bm5PMDdF?=
 =?utf-8?B?SXJoUHQyQmRaOUl1eVNvNEVsUmY5WGJHUGNJTXNnTmkvdElNV0pwRGUzZlgz?=
 =?utf-8?B?UmkrWXdsSHVGMFlVbm8rWGp5ZXdPQ0krbDg3T0JOQ1J5VzVGSjZYNVFsckRB?=
 =?utf-8?B?Yy94WWpZd01yNlZIaVc1M01Hc0NsL3FybnZBMzhuaU9acDNWOUpBUWdpek94?=
 =?utf-8?B?ZE5EajEyOURSdDhHeGc2R0xDRHVJVzVrMHdiWURaa0U5QnRoTm5EK2tHa3ly?=
 =?utf-8?B?eUhzanZwQldaclVqeldXcTh3aW1uMDkvbXFneUE2eHRxNHl4WklFcTZPS3Zj?=
 =?utf-8?B?SzI4ZWloN1lCUlhmZ0UrZENWRTJ6cHJ2Z1A4V0ZCakErWFRJMmdVWDd0V3lW?=
 =?utf-8?B?OXE0RjNOaEh3eUpUUlpXZnowc3lCSktHYmJxYzZpTHJNVkRNODNYNWtCSlVq?=
 =?utf-8?B?Z2s3WjVMRWxoQlBvY0RYZVExLzkrZjB1NTNuNUhhY2ZIT1JkZ3ROUVZrc3Qr?=
 =?utf-8?B?WVFETVd3a0doeVRsckFiUkNvREZiekZiUW9IcEZFaTFveXBMUlZyUk92cmVv?=
 =?utf-8?B?NGkyeE9pN2N3TnhGRnV0bFREczVJaVliVXROK2FOSFJIQkFvYTg1VUZQUDFM?=
 =?utf-8?B?elZLaFRKcnh4ZGx4M1JESC9WcSt1N3pxK0VJL3BtRXJyYzFWMTNyQW0yeHlF?=
 =?utf-8?B?aFhpeHE3eWIvZy9DY0FudVdrWkZQNkw0Yk0vT3B6RjFIdFlTZVFCSTNRcWZK?=
 =?utf-8?B?Q0ttbW1aZVQ0aEIzWlJlKzJPT3hUVHhSTHZ4a2NlWStVdjZRUWlCd05Vdm14?=
 =?utf-8?B?cDAxZE5BQ2NFRmpYWUxjMlEwVEhWenFZeVpqWG5xNEJYZWx4TVhQSEZqalB1?=
 =?utf-8?B?Q01GR1FNekphcVptUXZ6RXlCdGUxYUhMM0J1Nlg5TWVVK2szcG1jbDJjYzlm?=
 =?utf-8?B?cENnY3hCYk5ZTXdJZGNFM3RDeU1OeFNmaWZOMnYvOUcwanFwL2U1dkl5R2FC?=
 =?utf-8?B?N08vSk5lWkY1VXVtTkU0dXJvRVlxUEpzMGtwWXNPUm9GR3FqeURFcnRLUWNU?=
 =?utf-8?B?RVdONVBTdE9aWEpuYUZLSnl5NmxJcVoyTEFwa2dWM3RpMmlPN3pZT09TMzkr?=
 =?utf-8?B?VjFrUEdIWDI0aFVSSXdsNnVtczNCVXJZUVYxT0RuQmZDWTg3dExrWDExbXVX?=
 =?utf-8?B?clhicFdmdEVNaHd3VWhqQmdpNzlwRmd4ck9xNWRoanBuWk1PTkRDdmxaL0lB?=
 =?utf-8?B?eEh0cHptYkhnR0VNSGtPN3RNMEw4QzZ3SFNLbVZiQitHbUFKaXd3RnhZcDNH?=
 =?utf-8?B?Zm1YRkpRbTVxSC8zdm0xL1RkU0VjdGdaWTRJcUxsUEdLRXFENWdhSU1yYzhh?=
 =?utf-8?B?ZHJmNGtIVTlhVXQvMlo4Szczc3dHdUpyTGltN0hRNjAzOHUvVGJGMmQ5eitv?=
 =?utf-8?B?LzdUNjJhYXJoQWhzZjNOd2RZazNxcThSaWxOenR5UHhpVXYxR0pGZ05FcUg4?=
 =?utf-8?Q?Gqi3oezhPLcnDVj4hT?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf13aabf-c46f-4e6c-2556-08df5cb95b00
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 03:45:27.5164 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iKU520CwddiBDPqfdb8n/aFrpsfE41QDHnGGU9oDDqQmplaXzaayoPKuTzjzK/9e
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8986
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QU1EIEdlbmVyYWwNCg0KSGkgQ2hyaXN0aWFuLA0KDQpJIHdpbGwgZHJvcCB0aGlzIG9uZSBpbiB2
MTUuDQoNClRoYW5rcywNClJ1aWppbmcNCg0KLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCkZy
b206IEtvZW5pZywgQ2hyaXN0aWFuIDxDaHJpc3RpYW4uS29lbmlnQGFtZC5jb20+DQpTZW50OiBU
aHVyc2RheSwgRGVjZW1iZXIgMTcsIDIwMjYgNDo1MSBBTQ0KVG86IERvbmcsIFJ1aWppbmcgPFJ1
aWppbmcuRG9uZ0BhbWQuY29tPjsgYW1kLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCkNjOiBE
ZXVjaGVyLCBBbGV4YW5kZXIgPEFsZXhhbmRlci5EZXVjaGVyQGFtZC5jb20+OyBMaXUsIExlbyA8
TGVvLkxpdUBhbWQuY29tPjsgWmhhbmcsIEJveXVhbiA8Qm95dWFuLlpoYW5nQGFtZC5jb20+OyBX
dSwgRGF2aWQgPERhdmlkLld1M0BhbWQuY29tPjsgQ2hlbmcsIEJlbmphbWluIDxCZW5qYW1pbi5D
aGVuZ0BhbWQuY29tPjsgWWFvLCBZaW5qaWUgPFlpbmppZS5ZYW9AYW1kLmNvbT4NClN1YmplY3Q6
IFJlOiBbUEFUQ0ggdjEzIDAxLzEwXSBkcm0vYW1kZ3B1OiBza2lwIHVudXNlZCBlbnRpdGllcyBp
biBhbWRncHVfY3R4X2ZpbmkoKQ0KDQpPbiAxMi8xNy8yNiAwNDo1MSwgUnVpamluZyBEb25nIHdy
b3RlOg0KPiBBIGNvbnRleHQgY3JlYXRlcyBpdHMgZW50aXRpZXMgb24gZmlyc3QgdXNlLCBzbyBt
b3N0IG9mIHRoZQ0KPiBBTURHUFVfSFdfSVBfTlVNICogQU1ER1BVX01BWF9FTlRJVFlfTlVNIHNs
b3RzIGFyZSBlbXB0eS4gRG8gbm90IGFkZA0KPiB0aGVpciB6ZXJvIHRpbWUgdG8gdGhlIG1hbmFn
ZXI6IGVhY2ggYWRkIGlzIGFuIGF0b21pYyBvcGVyYXRpb24uDQoNClllYWggc28gd2hhdD8gQW4g
YXRvbWljIGFkZCBpcyB1c3VhbGx5IGNoZWFwZXIgdGhhbiBza2lwcGluZyBpdCB3aXRoIGEganVt
cC4NCg0KU28gdGhhdCBpcyBhIHJhdGhlciBiYWQgaWRlYS4NCg0KUmVnYXJkcywNCkNocmlzdGlh
bi4NCg0KPg0KPiBTaWduZWQtb2ZmLWJ5OiBSdWlqaW5nIERvbmcgPHJ1aWppbmcuZG9uZ0BhbWQu
Y29tPg0KPiAtLS0NCj4gdjEzOg0KPiAtIG5ldyBwYXRjaDogdGhlIE5WRSBIVyBJUCB0eXBlcyBh
ZGQgZW1wdHkgZW50aXR5IHNsb3RzIHRvIGV2ZXJ5DQo+ICAgY29udGV4dA0KPg0KPiAgZHJpdmVy
cy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X2N0eC5jIHwgMyArKysNCj4gIDEgZmlsZSBjaGFu
Z2VkLCAzIGluc2VydGlvbnMoKykNCj4NCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9h
bWQvYW1kZ3B1L2FtZGdwdV9jdHguYw0KPiBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2Ft
ZGdwdV9jdHguYw0KPiBpbmRleCAyZjAzNDkyMzM2OTUuLmQwZDgzOWIzODU3OCAxMDA2NDQNCj4g
LS0tIGEvZHJpdmVycy9ncHUvZHJtL2FtZC9hbWRncHUvYW1kZ3B1X2N0eC5jDQo+ICsrKyBiL2Ry
aXZlcnMvZ3B1L2RybS9hbWQvYW1kZ3B1L2FtZGdwdV9jdHguYw0KPiBAQCAtNDIxLDYgKzQyMSw5
IEBAIHZvaWQgYW1kZ3B1X2N0eF9maW5pKHN0cnVjdCBrcmVmICpyZWYpDQo+ICAgICAgICAgICAg
ICAgZm9yIChqID0gMDsgaiA8IEFNREdQVV9NQVhfRU5USVRZX05VTTsgKytqKSB7DQo+ICAgICAg
ICAgICAgICAgICAgICAgICBrdGltZV90IHNwZW5kOw0KPg0KPiArICAgICAgICAgICAgICAgICAg
ICAgaWYgKCFjdHgtPmVudGl0aWVzW2ldW2pdKQ0KPiArICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBjb250aW51ZTsNCj4gKw0KPiAgICAgICAgICAgICAgICAgICAgICAgc3BlbmQgPSBhbWRn
cHVfY3R4X2ZpbmlfZW50aXR5KGFkZXYsIGN0eC0+ZW50aXRpZXNbaV1bal0pOw0KPiAgICAgICAg
ICAgICAgICAgICAgICAgYXRvbWljNjRfYWRkKGt0aW1lX3RvX25zKHNwZW5kKSwgJm1nci0+dGlt
ZV9zcGVuZFtpXSk7DQo+ICAgICAgICAgICAgICAgfQ0KDQo=
