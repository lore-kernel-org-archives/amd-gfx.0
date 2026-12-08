Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1F1606A32D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 07:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3rflCea+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A8B310E377;
	Tue,  8 Dec 2026 07:03:27 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011029.outbound.protection.outlook.com [52.101.52.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB38010E377
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 07:03:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KicTZ4E+nPTqu5VDYg88ODbZPngFa5NL7CW/2rT/gT2S/4KDqUYN7QkLN6smUr8sYdonYvIBjo04uGT8o+Fh7KBKDQ14TfrOx3MnBGkFbGDnrR7FtmkHB1qjMVuKNr7nTk6OT0+8/jPsFFvz95tyUUNOW5w4/uLAYxDxNPU0fa2Bs6yYVB4eN/+45pS+3qw6q30C8AdG17oEwtGeTd+zYaBLr8Joc/Ropjx7iTnQEIEHNWkxfyXumJVHSQm735iJa0CpPhVekss0wm+pR/Nbg5S4kryVx2r6qe4pHgOFV1QBzj8x8XRBsq5v3g9Sl/7N2Vr4fQoBj2/Y71oHib3qlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tH3AnWifbOmormpDfDvAUaUD8J+gD+hrlsXxYhSxkdk=;
 b=xMtVz0E7aqvboAPUjN2ehY5pZv4NUqStr5RBafqxxHS/AlDo0ISbmPP86+1plsvU3jaMcq6IlOOMgjc8LI6jP3x8H3IvSH4c2PBxvwEeuDjWq4+OoCLnVC4XCj9BQjevpIowVkSVT8wxpiXJDnA1UGR4nuF7SX+OyEYQshkjEIRLKJJV0hKIkaOJR9M1M3Om5gmdW0H4znIuQb4r4l5qjGgviiYhjFB+oB7mtfe7vhLaqbtL8dtLwNAOnUHegzvtNXR2JUYe/dLFp9rqWhZfhdfpSPG0sJBvwaKw97dvRvSig08jRfz0qBVNLO7dNshvXtr8av2QRFPHOnsr5Gc0iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tH3AnWifbOmormpDfDvAUaUD8J+gD+hrlsXxYhSxkdk=;
 b=3rflCea+Jc46PUcNEjm4WVEYWldKUhdjhigp+f5Iv9i5Vt5ZPl5+r2R75cEoZa7liqz3Dz0x1kDiXTtKk2l2oXz3lsAI9AMghfbhWVuIWmaWS86JKZfenEGE5hc5k8YmhweOUrQHbuSMf2yaCNiMQRuqQ1amq7RzsIHMFl1JrCI=
Received: from BL1PR12MB5302.namprd12.prod.outlook.com (2603:10b6:208:31d::13)
 by CH1PPFC908D89D1.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::623) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 8 Dec 2026
 07:03:16 +0000
Received: from BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029]) by BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:03:16 +0000
From: "Deng, Emily" <Emily.Deng@amd.com>
To: "Wang, YuBiao (Ethan)" <YuBiao.Wang@amd.com>, "Wang, YuBiao (Ethan)"
 <YuBiao.Wang@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Koenig, Christian" <Christian.Koenig@amd.com>, "Lazar, Lijo"
 <Lijo.Lazar@amd.com>, "Skvortsov, Victor" <Victor.Skvortsov@amd.com>
Subject: RE: [PATCH] drm/amdgpu: Read nv mailbox payload before acking the host
Thread-Topic: [PATCH] drm/amdgpu: Read nv mailbox payload before acking the
 host
Thread-Index: AQHdgubFpBuTlNurAkWRNiiyel7XQLdScH6AgABMakA=
Date: Tue, 8 Dec 2026 07:03:16 +0000
Message-ID: <BL1PR12MB53028E41CC58F5F676A824D98F562@BL1PR12MB5302.namprd12.prod.outlook.com>
References: <20261203052517.1737243-1-YuBiao.Wang@amd.com>
 <CY1PR12MB9699BF19833C89F536299146E5562@CY1PR12MB9699.namprd12.prod.outlook.com>
In-Reply-To: <CY1PR12MB9699BF19833C89F536299146E5562@CY1PR12MB9699.namprd12.prod.outlook.com>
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
x-ms-traffictypediagnostic: BL1PR12MB5302:EE_|CH1PPFC908D89D1:EE_
x-ms-office365-filtering-correlation-id: 47273026-8e43-4c31-e089-08df54f95567
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|38070700021|261028144727099003|10067099003|56012099006|261026121527099003|261026140227099003|261022115727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info: z4eoc9f7XYUOetSpxQEkXKTuI8dlaC5zbRweFtNkzvYylodtLdfctYxC/zjRc437RsBqR6sDjoIDFGyCvhEDX8+CvFQjtNZpvmwh+USdhbygeSN6Cz87ytw/g/d2WT+MKvP4fWrXO3bjLUXMalZ7ZXuSEiEY/TmNDQvcW+wxkTlmHQbFsba+NXbf3aEs8TlzgBLd6WVORMY9dN0cYGQYO+wnGnBurzp6RdSB2A7tr4gKBZGnIAwkcFtb9lEzk7/e1dCe7hR30He/lB5pDdqCG2i8roK/i1NIbLlk2uxoqL2qIpuA7l0al1BDvFS1pSIWdw6IkAmg0/Pu3dKnp6lVUxNhBNcWHIis4SkgcT7bqJSFm1/szB4hSp7CSiu+qW9e8/gIQrk13tId+2ozBQt5pbYHNPCbJ9GliNtCAhF5ILGG/ZxLMkofafLlubj3rEPEngUyn22hio3ohaxcGUOsCfe3HDDNF3+COJ8H6GGkikjy5+57q1MVJ4WEuPmmlMH5SjnYfkkIslvQlBjw746U+x9/r9H0GUPEvL5cDHLt3vlR4fnmAo8ilKPQVG9dWjElBmVljl4odHHGQmV8ei5uUDEj8uKKFVNpX49mbXM6Rf0z0GQN7/vmC+vfcHdeX1UTbM9RQZyBPzjwyabgqlyfiE2foywfB01G9RuOuaxyw3TOMLKHa3tom+tFOrITr7HT3uytAUyrpHEEBXHC2JKkk12gNRR+2B03eR9nLD2nCJw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR12MB5302.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?0ZmNSQcGozZji/VXyTUVt4Y1mnfvs03/zVj9fqszJ+GKWHhAxCSn7EDjHINu?=
 =?us-ascii?Q?jYfqeTNBcgY/OvnaOKnM+CduDanIcYQsjrUCxA1j3lTUaP5DXClGkg6Ts/He?=
 =?us-ascii?Q?aE//zf1nYVIMv0WAYhYDcylITEiAWAn06/zKz11TWbHrVlI80mTonF0xaQYU?=
 =?us-ascii?Q?LQ3Yfb1iB9sYq5AMatkULlHAYQZu5s2KY/1L93N/xCaZ9/GumQSb07VqZ2LF?=
 =?us-ascii?Q?O/TSNxc+x1dxtJ56XryxM7cYyGeCYemtBU3biUme54iEzeyfw2bhxPjyoUGk?=
 =?us-ascii?Q?DticHQMF5AHeCO0pnmo9etsVZvHimFmdwkZpxkLiWAVuNiiSKhun6qfYoakc?=
 =?us-ascii?Q?qQDf5CPxTcjESc4C6vSIVyRQ/93G+XKTDfYb/qOSG4P1ymxyKw+y+rredLy+?=
 =?us-ascii?Q?WRUhHLaXc28zOaSUSUo9pEqph9FXxd1DtaFnASsH4uXp5hZV5vjpJ/IjB8T9?=
 =?us-ascii?Q?272cQlS+b/534tESBcEXgH8WM/TihTtyrV/MturnP+5qRYE8iGpe5OMcZmcy?=
 =?us-ascii?Q?j6H30XFSAgTpiEyNvuq2VYmuEmsNn0Ibue4rX55SJVVcaXaRM3gFBvE8H/hi?=
 =?us-ascii?Q?VH11kRGCwf/EG5hnofgHAX3IAgvOx8VH3mjDHaYbMeREqoVoEsIQwaNxkyfP?=
 =?us-ascii?Q?X3mnV6RH2QJLRn60XsQ4LUcOI9Q1k733uqhNUoVizEuXDWNiPQQCjHCSA4/U?=
 =?us-ascii?Q?422PDUNq0oDzHYKDmsyK2adv7npCHZTS6kLIuPSfsSCGt0BciJtuFrTF4jkS?=
 =?us-ascii?Q?wfA3lzXINfbMxihpDmjxlQL6vF2u9fC1ZVhkmpL/UMMlhA877OME/mK81RIa?=
 =?us-ascii?Q?w7epPSnIsKbkSOn2CWjEhzTH5ORy3C4iqSJCdU/d2SzJDq0y+XQD/k+N0ckc?=
 =?us-ascii?Q?hF1mnoOE1CQ2vFQyMibbUWYKmyKdHLpe5UboQpxG8uvsyM+T1vGOL3XzUru8?=
 =?us-ascii?Q?mQNLrK16xWBoKxWT/IB1JUb21g+JEQEaxg8LUfb60E1e/vn/ZkKLVRr9u4GV?=
 =?us-ascii?Q?/h3UI/2qmj2xNejeS3UVdARwKDvzrLOq3jhIuq78sVyT/Isupp6PuqR9Jaqc?=
 =?us-ascii?Q?jc70C+GRYQrMk/FNsj7+b9dJGtDX0n0kqxGxdlwtCGTL5vuVKOQRmDgrKiUH?=
 =?us-ascii?Q?zo+1MzQnuSt0difmO2xQqUL6i0zDzB71rQm2w580kQv+4rO0AKK92b94HCS0?=
 =?us-ascii?Q?21bsuQLAhJxbVCmZj3lKxtwNx0kCq1VQokhIPjemIYiIQ8nq6oAUGUyHb9fX?=
 =?us-ascii?Q?C9grU2Ay48O9LOOAkh0lqaFnUSSiElzE2uhRy6TAaKIrItMlYL1wK3yt7K+X?=
 =?us-ascii?Q?oKmRRz5sbM4w8CBu7+/YxhCclYrwa4rNgLMZQL2juWfbRBqMBUC9qpeoaj0l?=
 =?us-ascii?Q?BkCk9jAOmdLlPaW2fCKs1ev5EJ89eUrwmtQcXELfcD/cLfBKggR56WmAoOnm?=
 =?us-ascii?Q?fsglcDitjLgs7wYYRtmyIK5gIiI/TbZxb2wruN2tj91TEQ4tiIpQpqLWYZR/?=
 =?us-ascii?Q?uzv/gSNUeBwDZx9ehaZBUvvTtioEOdpHAieVLnNKoNsi2zTK5DpoezI9bfum?=
 =?us-ascii?Q?fQGHTVlpm67oakQQAUpZOfStgmv184ibwEl3VQ5+VR2swNV65Zq3a5BOLOj2?=
 =?us-ascii?Q?2Wm81bOf3g2dtIoAk2NlFCKqA0nb457Lka4ibc45MzUVCndeC9RDAR6gtaJX?=
 =?us-ascii?Q?5HPo7edWt5YXQ6tEn6bVDx6YWVPG6aSbyUSQEJGT/eCNk+bz?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5302.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47273026-8e43-4c31-e089-08df54f95567
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 07:03:16.5986 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qYsGjUTpXYn0LzMWYdh6zL7t466wYi1lypgj5edbaQDkfwwiqBDRDcCIlg0VLIrg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPFC908D89D1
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Hi YuBiao,
Thanks for the patch. The root cause and the fix look right to me: acking
before DW1-DW3 are read lets the host clear the buffer, and gating on
RCV_MSG_VALID makes the snapshot consistent because the host fills
DW0-DW3 before it sets TRN_MSG_VALID.

Emily Deng
Best Wishes


>-----Original Message-----
>From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> On Behalf Of Wang, Y=
uBiao
>(Ethan)
>Sent: Tuesday, December 8, 2026 10:24 AM
>To: Wang, YuBiao (Ethan) <YuBiao.Wang@amd.com>; amd-gfx@lists.freedesktop.=
org
>Cc: Koenig, Christian <Christian.Koenig@amd.com>; Lazar, Lijo
><Lijo.Lazar@amd.com>; Skvortsov, Victor <Victor.Skvortsov@amd.com>
>Subject: RE: [PATCH] drm/amdgpu: Read nv mailbox payload before acking the=
 host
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
><Lijo.Lazar@amd.com>; Skvortsov, Victor <Victor.Skvortsov@amd.com>; Wang,
>YuBiao (Ethan) <YuBiao.Wang@amd.com>
>Subject: [PATCH] drm/amdgpu: Read nv mailbox payload before acking the hos=
t
>
>The VF accepts a host message as soon as RCV_DW0 matches, without checking
>RCV_MSG_VALID, and reads DW1-DW3 only after acking, by which time the host
>may have cleared the buffer, so multi-dword replies such as the CRIT_REGIO=
N_V3
>size can be read as 0. Wait for RCV_MSG_VALID and snapshot DW0-DW3 before
>sending the ack.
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
>@@ -59,11 +59,14 @@ static enum idh_event xgpu_nv_mailbox_peek_msg(struct
>amdgpu_device *adev)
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
>@@ -72,6 +75,12 @@ static int xgpu_nv_mailbox_rcv_msg(struct amdgpu_device
>*adev,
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
>@@ -123,7 +132,8 @@ static void xgpu_nv_set_unrecov_err(struct amdgpu_devi=
ce
>*adev)
>        dev_err(adev->dev, "VF is in an unrecoverable state. Runtime Servi=
ces are
>halted.\n");  }
>
>-static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event ev=
ent)
>+static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event ev=
ent,
>+                           u32 *msg)
> {
>        int r;
>        uint64_t timeout, now;
>@@ -132,7 +142,7 @@ static int xgpu_nv_poll_msg(struct amdgpu_device *adev=
,
>enum idh_event event)
>        timeout =3D now + NV_MAILBOX_POLL_MSG_TIMEDOUT;
>
>        do {
>-               r =3D xgpu_nv_mailbox_rcv_msg(adev, event);
>+               r =3D xgpu_nv_mailbox_rcv_msg(adev, event, msg);
>                if (!r) {
>                        dev_dbg(adev->dev, "rcv_msg 0x%x after %llu ms\n",
>                                        event, NV_MAILBOX_POLL_MSG_TIMEDOU=
T - timeout +
>now); @@ -197,6 +207,7 @@ static int
>xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,  {
>        struct amdgpu_virt *virt =3D &adev->virt;
>        int r =3D 0, retry =3D 1;
>+       u32 msg[4] =3D {0};
>        enum idh_event event =3D -1;
>
>        mutex_lock(&virt->access_req_mutex);
>@@ -249,7 +260,7 @@ static int xgpu_nv_send_access_requests_with_param(str=
uct
>amdgpu_device *adev,
>        }
>
>        if (event !=3D -1) {
>-               r =3D xgpu_nv_poll_msg(adev, event);
>+               r =3D xgpu_nv_poll_msg(adev, event, msg);
>                if (r) {
>                        if (retry++ < 5)
>                                goto send_request; @@ -261,15 +272,15 @@ s=
tatic int
>xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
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
>+                                       adev->virt.xchg.header.size_kb =3D
>+ msg[3];
>                                        break;
>                                case GPU_CRIT_REGION_V3:
>                                        adev->virt.xchg.req_init_data_ver =
=3D GPU_CRIT_REGION_V3;
>-                                       adev->virt.xchg.size =3D
>RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
>+                                       adev->virt.xchg.size =3D msg[2];
>                                        break;
>                                default:
>                                        adev->virt.xchg.req_init_data_ver =
=3D GPU_CRIT_REGION_V1;
>@@ -279,12 +290,10 @@ static int
>xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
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
>+                                       adev->virt.xchg.header.size_kb =3D
>+ msg[3];
>                                        break;
>                                default:
>                                        break; @@ -293,15 +302,13 @@ stati=
c int
>xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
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

