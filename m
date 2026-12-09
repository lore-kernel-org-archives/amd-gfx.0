Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E944D606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 03:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SV+iQyNN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C18210E53A;
	Wed,  9 Dec 2026 03:16:55 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010026.outbound.protection.outlook.com [52.101.85.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1C2810E53A
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 03:16:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aSW6viZKNcHaM4tHzKTal10seOznrL0PKtT0f3QC7zgsW+Ho/u++5Kz+EvpZqby/nRwMSLKXg6cbFGjaaUFBwF+L8RQMCkBnpq/t17RrJNxvZkiMoBZdcXggWw5D2dswuaOucnJxR/Y/3FFD/E5le/I9CQLGgXCYvmEiaOrR/LqR6vZsKbCA99rLeaxO2PxJYYaeoOEdca7gf71Nxzbxrz/NZXmhJPgt3ItA5iu3V/LdniNJ6qoYPSAWyr+NsKmHE/bXDo7QjsIPd319tDkohIEBj39gecMtcO1R/eX20WsQYwqzY+abT6qgw6qtRvpFySEDNcGmpRSOZ6gpJSFKng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=frWyHFhRMCVV24EhJKEYdRNE86XD5sk00KK5mOMSKes=;
 b=gYQdZXRARb3J/PNIOOaGvgK87rX6OJyaSsNKN+h5M2c1YnfPsYkP0eIByxOJnlBG34JcgF1uKuHirMYgvwYgeT4ZtKqZ9tJBYvwxk3I2xflM74A4Mdry7g3c3CT7iENUjVn9RVui2GUvJcQk8EojhVMvwtIBaR1PmCSWs9EttPpRXLIciZL04bvwhPJ06ATeVyTcDjPU56gG5F5GKIN5VnFYOFlhRbTrEXjXDmthSkhHmQ6G4srKP1kN0R2ptjXsnyIIAF5dTdAfSZvj4yS0fteAD9kPyKnOKQ9dqPxQC4zN8E42Rx5B2/9AzYxzLm9iOXmK4YguBb2lfngnIJtjaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=frWyHFhRMCVV24EhJKEYdRNE86XD5sk00KK5mOMSKes=;
 b=SV+iQyNN5QFvw+sWlLGIyhbSwfTLoB6HPvfVhABQfDpo375WzmVuTRMn4lv4gGmfrSNAKlHJOZaOPVhgB8z+6f/pz9G11Hbc1Npt04CdCo239U8U6j0QxJGOl1u1D6qVmqaWYuQJit0F+L6ldHuDOrNMcPUDWPEsySEmYKxs9h0=
Received: from CY1PR12MB9699.namprd12.prod.outlook.com (2603:10b6:930:108::5)
 by MN2PR12MB4408.namprd12.prod.outlook.com (2603:10b6:208:26c::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 03:16:46 +0000
Received: from CY1PR12MB9699.namprd12.prod.outlook.com
 ([fe80::e27c:fbef:402c:4440]) by CY1PR12MB9699.namprd12.prod.outlook.com
 ([fe80::e27c:fbef:402c:4440%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 03:16:45 +0000
From: "Wang, YuBiao (Ethan)" <YuBiao.Wang@amd.com>
To: "Deng, Emily" <Emily.Deng@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Koenig, Christian" <Christian.Koenig@amd.com>, "Lazar, Lijo"
 <Lijo.Lazar@amd.com>, "Skvortsov, Victor" <Victor.Skvortsov@amd.com>
Subject: RE: [PATCH] drm/amdgpu: Read nv mailbox payload before acking the host
Thread-Topic: [PATCH] drm/amdgpu: Read nv mailbox payload before acking the
 host
Thread-Index: AQHdgua2tKGokRYv90upJo6yHjrNmbdScGzggABOKwCAAVK48A==
Date: Wed, 9 Dec 2026 03:16:45 +0000
Message-ID: <CY1PR12MB9699A955DF0740CBC7646D43E5552@CY1PR12MB9699.namprd12.prod.outlook.com>
References: <20261203052517.1737243-1-YuBiao.Wang@amd.com>
 <CY1PR12MB9699BF19833C89F536299146E5562@CY1PR12MB9699.namprd12.prod.outlook.com>
 <BL1PR12MB53028E41CC58F5F676A824D98F562@BL1PR12MB5302.namprd12.prod.outlook.com>
In-Reply-To: <BL1PR12MB53028E41CC58F5F676A824D98F562@BL1PR12MB5302.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-08T02:23:29.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY1PR12MB9699:EE_|MN2PR12MB4408:EE_
x-ms-office365-filtering-correlation-id: 0794e0f8-9f8a-4827-9811-08df55a2db13
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|38070700021|10067099003|56012099006|261102123227099003|261009223027099003|261022115727099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|18002099003|22082099003|11063799006|4143699003;
x-microsoft-antispam-message-info: uOrvD8bpzIb1C3bwi25EXcmCBRcfopIVk6h6CHe8OLvngBvqNxbebTy9nfnChFHwynrNLCtQzsu13wA2c30OB9H2IK0SaUgA6rRrQWiuDr2KYRhq0Cm9WTM0+JhLasKrHNs0mSKzqxsYGbNfWKuBV9I9aCD1fNQBP3FtxiZooQNvEPfXyj8RMgM1oMHijX4BUnzcVgFQJ6oY08oGrO65ROOJ6W3c8eFWwAtufKJiz3mVZuf9uPMGkZTMaCLzVmi7ixbKBC0NEaNjI2jO3xsSoLwZUq+72JRFh35/ctWBUEv1OBx9jJBaADbZwjLlv55VBmdWHWbUejE8Puv8D7eJCWOuSJ96LVPAkbM8AiBtP1Lb/vrZg/SxarVCE/nOxjkNCusSgP4DLeps38EDqYmiHKSMFbyPfi17sbNkVqFnPkBUuqiudWep4ZMbo2RG5Uw0kOQoz8xaDxIXLnFwuj4mwa1DIcNW9p0KZAIcDAVnK2gAZX6Vzqz7pjr0RELq0fX3V20pmSIGIitAGAv5mda9dwdSpuQuTl/TEGos59YM2kyXUVZD0cBNvghzr2h2O4ikPWhhylKgqetWrVrn/gSTBztscqjJ2u4YRYcMjVXVkWz+XTpJ6qGrow1pxyMLN3SxfR3ex0oI/o+HK8jXljdc6o/ZOjxRYvy0tuJJ5uqIDyHvtq6cWHFF0sVc9lFlqvTLOtoFGvAwkxWQLlAg0jJEs67zZcUJMbnzcjOSFNuofiI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY1PR12MB9699.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(38070700021)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(261022115727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(18002099003)(22082099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?LzqSIq0sU5x8TkpMPVY8b+B+UH5KmtbJpdanNDJDHVGasqJf/0lWVDf8kch2?=
 =?us-ascii?Q?bhWivFUQzVHEIMbGC1DKeZcYuAvmKZdr50b7gUveI3ZCmNhR1q/gpS7JGVqJ?=
 =?us-ascii?Q?vgZq0OogJ2HfyCcqrDH7YJJgBDiyux2M1T4wmX/uFuOieqr1r4FPphE2OpBw?=
 =?us-ascii?Q?SiW+uhUc2mrflmEb3y0bIwaDSxdUDyFI4OeAqTR+HFN9Zdr/SuGK5bnpSLYF?=
 =?us-ascii?Q?giqx/wSiQCrHC35RXiqpzxAK8GqokRcEs4XteIvCGEhwlQK72lagkgbzGtkU?=
 =?us-ascii?Q?ThzUnm6VtCyBV6t1Cx1vxE/lAHytEQRtQKPb1DhDr1SNuWqxQLtXEoNgElnF?=
 =?us-ascii?Q?v6FkF7uENplVshqTK4HegWsQGxNay4xYlYygX6ubVSyAJi/ATIFvtMUB+mXl?=
 =?us-ascii?Q?iyrowk2SM2wySSSihB5mV2aRNHepQHtLkmocWAgblN/h8jx0SOZ/wTCg5zSl?=
 =?us-ascii?Q?P4jqRITvRdLh4P/VNGXoveK8MIvc80vPECPsrWEdzsnjWzgeq/miy6srp0s6?=
 =?us-ascii?Q?w03+6yitzH6gNWkPnbktS4mpuEq3EoWdLdk219FTU75YwKPCUTyxrl57dZMD?=
 =?us-ascii?Q?4nc872g2owmzCW0HnHQtFWzbw5hnP0RiHaWRCWDQKvWGZs1U3AWyVJi/2e9Q?=
 =?us-ascii?Q?JyzM/HyHm+U0p62J7XZeIskqMVe7+tlTx09bSr08vAGMvczDWqm4VzIJxMwM?=
 =?us-ascii?Q?amPeE0wI/pb2Tdx1FbeD7nBnvgWGr2c6aenaXrLPu+zwTj/ZxQlIkIb9u7sn?=
 =?us-ascii?Q?mEJ9WWTV1bG7GbwAf1iDgmfdNMsT9L8w9yx2cQEvy6lO6VagrQjTijqyvyOu?=
 =?us-ascii?Q?0xetifbJai9uFJDo9rEU00cNnN2p3oIn4kv6N4FsWhF0hf0i+edJ4cLZ5cFK?=
 =?us-ascii?Q?opDd6ocJWODqXm843Wa3Lj7VT+Gr6Ip9CnljRLhV2ucM9uBNxwsKGvxeB3Ki?=
 =?us-ascii?Q?VjBroJNBJioi3A7j9+Zr7jmHE/REr5Q9JT4+zvfCIUvkCeQhNK+Q/WZtSZMj?=
 =?us-ascii?Q?1mZaW0ZTCuekVUdJFPlIWto9Y7DP0f8yyVAQZERbTub59d7kp0EIV8dHdIEA?=
 =?us-ascii?Q?ToP3JAVy7QIvuJsFQvYXZGjZA6ZzrBbumW8JyUvuQHNiDkz5WP8m5/Qagn0t?=
 =?us-ascii?Q?jS1aKLovYR5M4EITT2SAPBx5nM8TlDtlY3+SvOLZ5Hw/Bh/TbswxQFR2Qzcb?=
 =?us-ascii?Q?gKTU+gySxGFNW8XAAzbs9k1At07umOefHN+MgjysNStPi8AKG6CpSGGKzI7k?=
 =?us-ascii?Q?EcpZsAu8YQs4ric8p00SFeZtsRIEY2pyuGx/edt7Pf8cS/nNHhqkg4ex4G7j?=
 =?us-ascii?Q?nkVbkjVXt3KYnRm1rsauk6Aoa6lUu2i/zOxi0yZTtCwev+PnTa/Qsc9KN3Qm?=
 =?us-ascii?Q?BSJp1bbfXbBuXVmuSg2Fa01bU/Yr3YJ76SbZ/xQA+/BvrmblToJ0iNrHX0J5?=
 =?us-ascii?Q?En63FHbaDzok85m8UwFuuiG1Ha+JLeL0dbydfpXKBhC/zJFcVWUXZTxr5QaI?=
 =?us-ascii?Q?OYajbm0ICi+5DEAqwXwIWkMo1g1Tis9y8NljtA5mjxPyeTqc9DRymIiMf/9E?=
 =?us-ascii?Q?wtukg+Us3XLtmPOA4zDFg2Tleo+WgTlXa4rvUg6gYr/JC/DrUb1QSUeH4ada?=
 =?us-ascii?Q?kxA4347JQ/S89/s2q0jo9iuq/0Q1F4EyWM9BSUo7wfBk5ffZR7ljxmeqRjHV?=
 =?us-ascii?Q?8aFdKiKD+7/zkEr7M7N1wyWJnptnr+04VIiABA/udyMAO/Rs?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9699.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0794e0f8-9f8a-4827-9811-08df55a2db13
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 03:16:45.8373 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ulosmg+LX+BzOE22JlWmRY2wuZ/6YtU3pOzxTRSVqcuWlhjUyQ4cC8EoJ61R5AaNyA8b2BPVU1BDZ0YNYUDlNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4408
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Thank you Emily.

Could I consider this as an Acked-by and submit the patch? I think no one h=
as other comments for about a week.

Regards,
Yubiao

-----Original Message-----
From: Deng, Emily <Emily.Deng@amd.com>
Sent: Tuesday, December 8, 2026 3:03 PM
To: Wang, YuBiao (Ethan) <YuBiao.Wang@amd.com>; Wang, YuBiao (Ethan) <YuBia=
o.Wang@amd.com>; amd-gfx@lists.freedesktop.org
Cc: Koenig, Christian <Christian.Koenig@amd.com>; Lazar, Lijo <Lijo.Lazar@a=
md.com>; Skvortsov, Victor <Victor.Skvortsov@amd.com>
Subject: RE: [PATCH] drm/amdgpu: Read nv mailbox payload before acking the =
host

AMD General

Hi YuBiao,
Thanks for the patch. The root cause and the fix look right to me: acking b=
efore DW1-DW3 are read lets the host clear the buffer, and gating on RCV_MS=
G_VALID makes the snapshot consistent because the host fills
DW0-DW3 before it sets TRN_MSG_VALID.

Emily Deng
Best Wishes


>-----Original Message-----
>From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> On Behalf Of
>Wang, YuBiao
>(Ethan)
>Sent: Tuesday, December 8, 2026 10:24 AM
>To: Wang, YuBiao (Ethan) <YuBiao.Wang@amd.com>;
>amd-gfx@lists.freedesktop.org
>Cc: Koenig, Christian <Christian.Koenig@amd.com>; Lazar, Lijo
><Lijo.Lazar@amd.com>; Skvortsov, Victor <Victor.Skvortsov@amd.com>
>Subject: RE: [PATCH] drm/amdgpu: Read nv mailbox payload before acking
>the host
>
>AMD General
>
>Gent ping on this review. Thanks.
>
>-----Original Message-----
>From: YuBiao Wang <YuBiao.Wang@amd.com>
>Sent: Thursday, December 3, 2026 1:25 PM
>To: amd-gfx@lists.freedesktop.org
>Cc: Koenig, Christian <Christian.Koenig@amd.com>; Lazar, Lijo
><Lijo.Lazar@amd.com>; Skvortsov, Victor <Victor.Skvortsov@amd.com>;
>Wang, YuBiao (Ethan) <YuBiao.Wang@amd.com>
>Subject: [PATCH] drm/amdgpu: Read nv mailbox payload before acking the
>host
>
>The VF accepts a host message as soon as RCV_DW0 matches, without
>checking RCV_MSG_VALID, and reads DW1-DW3 only after acking, by which
>time the host may have cleared the buffer, so multi-dword replies such
>as the CRIT_REGION_V3 size can be read as 0. Wait for RCV_MSG_VALID and
>snapshot DW0-DW3 before sending the ack.
>
>Signed-off-by: YuBiao Wang <YuBiao.Wang@amd.com>
>---
> drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c | 45 ++++++++++++++++-----------
> 1 file changed, 26 insertions(+), 19 deletions(-)
>
>diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>index f6e99b07c074..3fa6212a2bf9 100644
>--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>@@ -59,11 +59,14 @@ static enum idh_event
>xgpu_nv_mailbox_peek_msg(struct amdgpu_device *adev)
>
>
> static int xgpu_nv_mailbox_rcv_msg(struct amdgpu_device *adev,
>-                                  enum idh_event event)
>+                                  enum idh_event event, u32 *msg)
> {
>        int r =3D 0;
>        u32 reg;
>
>+       if (!(RREG8(NV_MAIBOX_CONTROL_RCV_OFFSET_BYTE) & 1))
>+               return -ENOENT;
Suggestion to replace the magic numbers with named
   definitions in mxgpu_nv.h, for example:
     #define NV_MAILBOX_RCV_MSG_VALID   BIT(0)
     #define NV_MAILBOX_RCV_MSG_ACK     BIT(1)
     #define NV_MAILBOX_MSG_DWS         4

>+
>        reg =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW0);
>        if (reg =3D=3D IDH_FAIL)
>                r =3D -EINVAL;
>@@ -72,6 +75,12 @@ static int xgpu_nv_mailbox_rcv_msg(struct
>amdgpu_device *adev,
>        else if (reg !=3D event)
>                return -ENOENT;
>
>+       /* host clears the msg buffer once it sees the ack */
>+       msg[0] =3D reg;
>+       msg[1] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1);
>+       msg[2] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
>+       msg[3] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW3);
>+
>        xgpu_nv_mailbox_send_ack(adev);
>
>        return r;
>@@ -123,7 +132,8 @@ static void xgpu_nv_set_unrecov_err(struct
>amdgpu_device
>*adev)
>        dev_err(adev->dev, "VF is in an unrecoverable state. Runtime
>Services are halted.\n");  }
>
>-static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event
>event)
>+static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event ev=
ent,
>+                           u32 *msg)
> {
>        int r;
>        uint64_t timeout, now;
>@@ -132,7 +142,7 @@ static int xgpu_nv_poll_msg(struct amdgpu_device
>*adev, enum idh_event event)
>        timeout =3D now + NV_MAILBOX_POLL_MSG_TIMEDOUT;
>
>        do {
>-               r =3D xgpu_nv_mailbox_rcv_msg(adev, event);
>+               r =3D xgpu_nv_mailbox_rcv_msg(adev, event, msg);
>                if (!r) {
>                        dev_dbg(adev->dev, "rcv_msg 0x%x after %llu ms\n",
>                                        event,
>NV_MAILBOX_POLL_MSG_TIMEDOUT - timeout + now); @@ -197,6 +207,7 @@
>static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *a=
dev,  {
>        struct amdgpu_virt *virt =3D &adev->virt;
>        int r =3D 0, retry =3D 1;
>+       u32 msg[4] =3D {0};
>        enum idh_event event =3D -1;
>
>        mutex_lock(&virt->access_req_mutex);
>@@ -249,7 +260,7 @@ static int
>xgpu_nv_send_access_requests_with_param(struct
>amdgpu_device *adev,
>        }
>
>        if (event !=3D -1) {
>-               r =3D xgpu_nv_poll_msg(adev, event);
>+               r =3D xgpu_nv_poll_msg(adev, event, msg);
>                if (r) {
>                        if (retry++ < 5)
>                                goto send_request; @@ -261,15 +272,15
>@@ static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device=
 *adev,
>                                adev->virt.xchg.req_init_data_ver =3D 0;
>                } else {
>                        if (req =3D=3D IDH_REQ_GPU_INIT_DATA) {
>-                               switch (RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV=
_DW1)) {
>+                               switch (msg[1]) {
>                                case GPU_CRIT_REGION_V2:
>                                        adev->virt.xchg.req_init_data_ver =
=3D GPU_CRIT_REGION_V2;
>-                                       adev->virt.xchg.header.offset =3D
>RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
>-                                       adev->virt.xchg.header.size_kb =3D
>RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW3);
>+                                       adev->virt.xchg.header.offset =3D =
msg[2];
>+                                       adev->virt.xchg.header.size_kb
>+ =3D msg[3];
>                                        break;
>                                case GPU_CRIT_REGION_V3:
>                                        adev->virt.xchg.req_init_data_ver =
=3D GPU_CRIT_REGION_V3;
>-                                       adev->virt.xchg.size =3D
>RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
>+                                       adev->virt.xchg.size =3D msg[2];
>                                        break;
>                                default:
>
>adev->virt.xchg.req_init_data_ver =3D GPU_CRIT_REGION_V1; @@ -279,12
>+290,10 @@ static int xgpu_nv_send_access_requests_with_param(struct amdgp=
u_device *adev,
>                                }
>                        }
>                        if (req =3D=3D IDH_REQ_GPU_INIT_XCHG_REGION) {
>-                               switch (RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV=
_DW1)) {
>+                               switch (msg[1]) {
>                                case GPU_CRIT_REGION_V3:
>-                                       adev->virt.xchg.header.offset =3D
>-                                               RREG32_NO_KIQ(mmMAILBOX_MS=
GBUF_RCV_DW2);
>-                                       adev->virt.xchg.header.size_kb =3D
>-                                               RREG32_NO_KIQ(mmMAILBOX_MS=
GBUF_RCV_DW3);
>+                                       adev->virt.xchg.header.offset =3D =
msg[2];
>+                                       adev->virt.xchg.header.size_kb
>+ =3D msg[3];
>                                        break;
>                                default:
>                                        break; @@ -293,15 +302,13 @@
>static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *a=
dev,
>                }
>
>                /* Retrieve checksum from mailbox2 */
>-               if (req =3D=3D IDH_REQ_GPU_INIT_ACCESS || req =3D=3D
>IDH_REQ_GPU_RESET_ACCESS) {
>-                       adev->virt.xchg.checksum_key =3D
>-                               RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
>-               }
>+               if (req =3D=3D IDH_REQ_GPU_INIT_ACCESS || req =3D=3D
>IDH_REQ_GPU_RESET_ACCESS)
>+                       adev->virt.xchg.checksum_key =3D msg[2];
>
>                /* Retrieve PTL response from mailbox */
>                if (req =3D=3D IDH_REQ_PTL_UPDATE) {
>-                       u32 dw1 =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1=
);
>-                       u32 dw2 =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2=
);
>+                       u32 dw1 =3D msg[1];
>+                       u32 dw2 =3D msg[2];
u32 dw1 =3D msg[1] / dw2 =3D msg[2] in the PTL branch can use
   msg[] directly. Please also run checkpatch --strict; the quoted patch
   has line breaks after "size_kb =3D" that I assume are mail wrapping, but
   please check there is no trailing whitespace.

>                        u32 status =3D AMD_SRIOV_PTL_UNPACK_STATUS(dw1);
>
>                        if (status =3D=3D AMD_SRIOV_RESP_UNSUPPORTED) {
>--
>2.34.1


