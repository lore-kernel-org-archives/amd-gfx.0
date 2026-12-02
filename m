Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AE0606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 16:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OnVZqwhW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C852310E3BD;
	Wed,  2 Dec 2026 16:16:28 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010017.outbound.protection.outlook.com [52.101.201.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E5BC311233D
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 16:16:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QKeV/4T9F5X6BsKtWY6+SqjXY1vnz9a+LFc1hj2ZuW9zBP09EAJtWd4oE1iIeW/H50v2GdGo9f4IiZH26gdHlMrIy64P3A3+dknYjDu6IV0Fqakj6A05GSG+R8B7y2O4nzLuOMpUHOuYc3hOaEOYin32VslEAcgN1eZGAFNNFJij926gao98+rUj+Am9h6TFp28sIrlwJG9rXNfIRpd525BapLAj3zQQHYeW3Q/O9KulpM6XINF/v+Ljiyss7tv7X1eZ1wD/pkGzbq5TZrBgme8WOIjj2YLKm2kEKYu+KSwCeaB/S8sTxdiJtekUDWz+MTjFZXaW+CHwqMVuXjZN3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nqi4vgQqGwla4mRBMqSdZQS9PwdZpWrvlxYc8dKLw5Q=;
 b=XbSa0BHb7wA4g/xKNZk98twem5EHL1CdMzhf5+U+uGaCm8mqPaiv87suaYlTVMeoNs7y6qhEP0fRdmThwifFBxzsl+GOl7xSvq4UYcbBU0XMnMOFUvDhYbmgr4X4dUcJzpQxof2seMPbvff4oD9KcZ0rcpB9sIoi9TZPxG8jnnujtHyk/hPkq4FleXyTqvlxvORe+bLiR1x9w+YBMIJi/2eE5DMdyF1+/AQl7mThaYB+OHqvSC0wpYXhpH2mhDVlKSMnHMJYxowq6ZhFRvwyZBQ22y2poFhePj+FYuHqrlW3MCw82M2E4OO+S1MKF0XtMRDJnFg1NxA5lYwQhlinVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nqi4vgQqGwla4mRBMqSdZQS9PwdZpWrvlxYc8dKLw5Q=;
 b=OnVZqwhWTGx5U1IUi6Eu6kC7BDfskInVvLyuaCF3ddvOYnlkOj1a4CYVlKDuZhuHWwTQD2HJbCmnot1mCq7IhRh8B7IZtlNhXv51wVSnZLCtIhP4BB3SnZ/xsDw7/Svw7tHrve4qXz+9WeuSjBLgV9bn1CY9sz86dDzWxYFCi8k=
Received: from CH1PPF2C6B99E0C.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::609) by PH7PR12MB6978.namprd12.prod.outlook.com
 (2603:10b6:510:1b8::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:16:14 +0000
Received: from CH1PPF2C6B99E0C.namprd12.prod.outlook.com
 ([fe80::b00c:cb42:eaa6:3c8f]) by CH1PPF2C6B99E0C.namprd12.prod.outlook.com
 ([fe80::b00c:cb42:eaa6:3c8f%8]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:16:13 +0000
From: "Mohan Marimuthu, Yogesh" <Yogesh.Mohanmarimuthu@amd.com>
To: "Deucher, Alexander" <Alexander.Deucher@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH 09/11] drm/amdgpu: add UAPI to create user queue gangs
Thread-Topic: [PATCH 09/11] drm/amdgpu: add UAPI to create user queue gangs
Thread-Index: AQHdgnUXlSgnIi29JEG6kbC5YuWSfrdJ63Qi
Date: Wed, 2 Dec 2026 16:16:13 +0000
Message-ID: <CH1PPF2C6B99E0C5DFBE6D74CE2BBDF23D9FF4C2@CH1PPF2C6B99E0C.namprd12.prod.outlook.com>
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
 <20261202155137.1102730-9-alexander.deucher@amd.com>
In-Reply-To: <20261202155137.1102730-9-alexander.deucher@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-02T16:16:12.814Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD
 Public; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=1;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH1PPF2C6B99E0C:EE_|PH7PR12MB6978:EE_
x-ms-office365-filtering-correlation-id: 8bd87791-24e8-4446-592e-08df508f95c7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|38070700021|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|11063799006|4143699003|8096899003|3023799007;
x-microsoft-antispam-message-info: Gg/eYjs9xcOF7Sb2w1UPPhLEBih1sEjfm597PSfjITyP0iSIqI4D4C8wm8WZvrYi7Xu3UaqnLslNY2J/mKn3cRzZWKXf4Pd9G/f8V9BpdaGSyf/JvqVR+0yphpo5ET/cUL6gDSTyI+YLorLS8k+qGdufyfx7mco2iZ65iAcAfLnWSbQZVUMdh9iJGQvqFuNy0JiMq1FTFPG20C7YnHDXvo21qcJ52KqUVY9hO/OxK+KZ6Z0lJ18B9Y7vONMnPXtTHjRh/tzBtd8piCYRa99ca0pqLHNEtqonsGzTn6ZseYlAWfiRYUFsiDM7SymGwTD233XP0xhRSFbCjlO3CljLG0NqoD2akZ01XE83pPa9bpqGCimKldNzBUi5ZkL0u0hKAvrigCg7xiaLxfbCUw/cl7cCwfCSRNDL2TCxp81Sfl/wjpueE8f8hI/kxGk06V60+ZbrgGkui3byfjK1g17fVCuinBpzdl18zUlhuDO++p1gVGcuteu/T2DMrCTXI0BPy3OfQUkNJMEfljLWUHD8x+dPbET0QSpmbyM9HD0gxdRR0Ttqjmu0glRvvlFIgv9IjPalRKbp37OiporRsdRSBNOw/RS1to4tzcVqX4fL8JBoYQAi1TWO2kDP6IXjVCOXv0VbsBxtKiFIp0qd/RGKxkAV7abBOzd7gpkFWVzotByq/hGKzKwU+oJwlShsofMn4S94le6Uil6alvjBaK+r+diR8zDdAMglPZogOHUOsgc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH1PPF2C6B99E0C.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(38070700021)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006)(4143699003)(8096899003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?wIUvYDPkRdOS87+e0mNFkiF/0Wzg78GhLAjxKRux9d6Fu9ZHg1/frQ1kPU?=
 =?iso-8859-1?Q?8QPzPdp+iiX7iWA9QR1lac+zLDTs9/Rz+LU9K2ATJr71XAo7IvJSa2VcYb?=
 =?iso-8859-1?Q?DNcRwInkw2VAhLw9ptyAxW3K9bxz/BsLvoEfF24DLhuaW9yqeekgNIWcN+?=
 =?iso-8859-1?Q?U0aQX8wUFwynbN/JvSYMlUgsnvexR6WPZrqYjuFwpl1aYb3f0ZYkDEgoFH?=
 =?iso-8859-1?Q?04+AIwsDBJcca/7aiR230/D7YZqgq4NxkxH2AqxY+6Yy9oFpKNiYXn1Dqd?=
 =?iso-8859-1?Q?hmGO2Il9Vkt113i0m4nmuR/oASY++85sJQP+ARrAYaRJpGeAKoQZ69qScp?=
 =?iso-8859-1?Q?R/nrakPgc4ZXcmcNlm2Bp6wbfDs7kUTXGlUrdWN3HpfkSKAahvzWTGXCFv?=
 =?iso-8859-1?Q?Cf/zcAlqCnUvhOTfqAXqghn8jIAIcYUi6BesL7li8y56ACToAAq3dZdm0j?=
 =?iso-8859-1?Q?6dGZq+dqIn/3QgDZItwufvmWmJ9lQeTHpkCfjSUTOslc94ZUwK8vamYUZe?=
 =?iso-8859-1?Q?7dVQ5umkRosSQWRH6A1asK4K+cJbNhJqc2b6NAD9tXKyMM4uLmRwp1F0K7?=
 =?iso-8859-1?Q?vfgNz+fTCYKtif1b6Kgi8l5L+LKxPpDw71xoV8rM9gxAJemSBoHdku4cEP?=
 =?iso-8859-1?Q?dMo/6iNAZArtnpgPHnzPy5VjlArXaCaNjjMMGqGosRPyFjCU4jBtqdeKyS?=
 =?iso-8859-1?Q?oCo1fQesqDTkuHPFtjjA7bxj1BKQ5NaAnWoaFIbrvQB9Rr15a4uBSaXjR1?=
 =?iso-8859-1?Q?tNb3a6WpglZdZbe7Is2JpPjsr91bkDCJnEpU9Wd+WgBAoPFU5+YPzmb8B+?=
 =?iso-8859-1?Q?Whdx4lhK/ruDLTI2HeCWnSxNGjZFMM7kEkDh9WD5BRqTHUvcNU/fI9EVqj?=
 =?iso-8859-1?Q?vu5jB/2mSSd0zhfQPIhU3NB/01V4juwcQ1eYPRm47GxxgHEz7aAmGmO3pG?=
 =?iso-8859-1?Q?62ljLrmQGX8iSJsZIsv1c5UYWVrwVtJQHQpPOMvMdEU8zA1/xJuq8jrZ6c?=
 =?iso-8859-1?Q?7ugK8l2AGWrLx6+p193WJNQd0HL5ll5ZGocjPGWVrV6bL+mHc7cvxOsFtA?=
 =?iso-8859-1?Q?ehjW2MSqxChyk4ladG3SCdGlnQNQyeI4wd7kfy7mJe2u6Ry4rpaRuaosnc?=
 =?iso-8859-1?Q?ylx2svYfq0VOccm0QpFduILIU3p/0toCvUN2Av+VfpAiT3i+FhtCCTucNL?=
 =?iso-8859-1?Q?qDkT4nIKjcuoRz4FLZ5r6GDQ3mIBaAlYz2TDCWt1ULldt2+AFBvU8ycNEe?=
 =?iso-8859-1?Q?gHAJEmgDZb3ThzXeqAvR0hkrb/tOyKstQ66aVvfmUYPUr2LIG0bq2Y+H9t?=
 =?iso-8859-1?Q?RTeq0i/BnoXbceyA9grl8t+gkf/Ud/qlGW75tJl7JOx6cAqi6NosUPnmIj?=
 =?iso-8859-1?Q?CLuD1IwmUyQTI5tyQnZZii7gH5Uv0n7NM6fOT1ntWJtWG+s6uFz4ieIzzP?=
 =?iso-8859-1?Q?ZJwTibRXiltwWST5kP+Y7M5DktYMqBdKAA1SiYLV56ZYY7/pZwEPgd4H+5?=
 =?iso-8859-1?Q?rSn/UU2MVCcD15TvsdzBbemuVPEcnJMBhzIRMB7wyau8Zna6aqXsm6NKH1?=
 =?iso-8859-1?Q?EEDKZ/555XJPWEb+NWVk+yrnJR8lu35L5xq3HQf8mtrZB4rTJ5Agcy6zTK?=
 =?iso-8859-1?Q?dq+aoHciG1lQSTNNbxdTTUIz5Nqx/ImdxiZCO0N6NwbOREwUoPoUF9MczP?=
 =?iso-8859-1?Q?9gYDvgfBl7lHP01uk1YYAqNDvXdXP9IiIFzv5gOaU58pIwiGrwQg+Mz/nG?=
 =?iso-8859-1?Q?CCWALev9VmuLR+utG3Zpg41SR7SQDjlM/0fdY7JTWhRgTLR9IZccwwy5RX?=
 =?iso-8859-1?Q?lisvYHsocg=3D=3D?=
Content-Type: multipart/alternative;
 boundary="_000_CH1PPF2C6B99E0C5DFBE6D74CE2BBDF23D9FF4C2CH1PPF2C6B99E0C_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH1PPF2C6B99E0C.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8bd87791-24e8-4446-592e-08df508f95c7
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 16:16:13.2942 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: haWOCyHr1C6EuieHHz5lkPZmGlvZaA29jbR4SZg7/6+wK59NekZyAtm7UJf1spc3HW1PRgqC9Iqidq70Ldti/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6978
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_CH1PPF2C6B99E0C5DFBE6D74CE2BBDF23D9FF4C2CH1PPF2C6B99E0C_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Public


This patch is Acked-by: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd.c=
om>

________________________________
From: Alex Deucher <alexander.deucher@amd.com>
Sent: Wednesday, December 2, 2026 9:21 PM
To: amd-gfx@lists.freedesktop.org <amd-gfx@lists.freedesktop.org>
Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Mohan Marimuthu, Yogesh=
 <Yogesh.Mohanmarimuthu@amd.com>
Subject: [PATCH 09/11] drm/amdgpu: add UAPI to create user queue gangs

Queues in a gang will schedule together.

v2: leader/follower rename

Cc: Yogesh Mohan Marimuthu <yogesh.mohanmarimuthu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 include/uapi/drm/amdgpu_drm.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 2379618f5df1f..b805b05e9e45e 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -340,6 +340,7 @@ union drm_amdgpu_ctx {
 /* user queue IOCTL operations */
 #define AMDGPU_USERQ_OP_CREATE  1
 #define AMDGPU_USERQ_OP_FREE    2
+#define AMDGPU_USERQ_OP_CREATE_GANG    3

 /* queue priority levels */
 /* low < normal low < normal high < high */
@@ -422,6 +423,15 @@ struct drm_amdgpu_userq_in {
         __u64 mqd_size;
 };

+struct drm_amdgpu_userq_in_create_gang {
+       /** AMDGPU_USERQ_OP_* */
+       __u32   op;
+       __u32   pad;
+       /** Queue ids passed for operation USERQ_OP_CREATE_GANG */
+       __u32   leader_queue_id;
+       __u32   follower_queue_id;
+};
+
 /* The structure to carry output of userqueue ops */
 struct drm_amdgpu_userq_out {
         /**
@@ -435,6 +445,7 @@ struct drm_amdgpu_userq_out {

 union drm_amdgpu_userq {
         struct drm_amdgpu_userq_in in;
+       struct drm_amdgpu_userq_in_create_gang in_cg;
         struct drm_amdgpu_userq_out out;
 };

--
2.56.1


--_000_CH1PPF2C6B99E0C5DFBE6D74CE2BBDF23D9FF4C2CH1PPF2C6B99E0C_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div>
<div style=3D"font-family: Calibri; text-align: left; color: rgb(0, 0, 255)=
; margin-left: 5pt; font-size: 10pt;">
Public</div>
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div id=3D"appendonsend"></div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
This patch is Acked-by: Yogesh Mohan Marimuthu &lt;yogesh.mohanmarimuthu@am=
d.com&gt;</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<hr style=3D"display: inline-block; width: 98%;">
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<b>From:</b> Alex Deucher &lt;alexander.deucher@amd.com&gt;<br>
<b>Sent:</b> Wednesday, December 2, 2026 9:21 PM<br>
<b>To:</b> amd-gfx@lists.freedesktop.org &lt;amd-gfx@lists.freedesktop.org&=
gt;<br>
<b>Cc:</b> Deucher, Alexander &lt;Alexander.Deucher@amd.com&gt;; Mohan Mari=
muthu, Yogesh &lt;Yogesh.Mohanmarimuthu@amd.com&gt;<br>
<b>Subject:</b> [PATCH 09/11] drm/amdgpu: add UAPI to create user queue gan=
gs </div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-size: 11pt;">Queues in a gang will schedule together.<br=
>
<br>
v2: leader/follower rename<br>
<br>
Cc: Yogesh Mohan Marimuthu &lt;yogesh.mohanmarimuthu@amd.com&gt;<br>
Signed-off-by: Alex Deucher &lt;alexander.deucher@amd.com&gt;<br>
---<br>
&nbsp;include/uapi/drm/amdgpu_drm.h | 11 +++++++++++<br>
&nbsp;1 file changed, 11 insertions(+)<br>
<br>
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h<=
br>
index 2379618f5df1f..b805b05e9e45e 100644<br>
--- a/include/uapi/drm/amdgpu_drm.h<br>
+++ b/include/uapi/drm/amdgpu_drm.h<br>
@@ -340,6 +340,7 @@ union drm_amdgpu_ctx {<br>
&nbsp;/* user queue IOCTL operations */<br>
&nbsp;#define AMDGPU_USERQ_OP_CREATE&nbsp; 1<br>
&nbsp;#define AMDGPU_USERQ_OP_FREE&nbsp;&nbsp;&nbsp; 2<br>
+#define AMDGPU_USERQ_OP_CREATE_GANG&nbsp;&nbsp;&nbsp; 3<br>
&nbsp;<br>
&nbsp;/* queue priority levels */<br>
&nbsp;/* low &lt; normal low &lt; normal high &lt; high */<br>
@@ -422,6 +423,15 @@ struct drm_amdgpu_userq_in {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; __u64 mqd_size;<br>
&nbsp;};<br>
&nbsp;<br>
+struct drm_amdgpu_userq_in_create_gang {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /** AMDGPU_USERQ_OP_* */<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; __u32&nbsp;&nbsp; op;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; __u32&nbsp;&nbsp; pad;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /** Queue ids passed for operation US=
ERQ_OP_CREATE_GANG */<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; __u32&nbsp;&nbsp; leader_queue_id;<br=
>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; __u32&nbsp;&nbsp; follower_queue_id;<=
br>
+};<br>
+<br>
&nbsp;/* The structure to carry output of userqueue ops */<br>
&nbsp;struct drm_amdgpu_userq_out {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /**<br>
@@ -435,6 +445,7 @@ struct drm_amdgpu_userq_out {<br>
&nbsp;<br>
&nbsp;union drm_amdgpu_userq {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; struct drm_amdgpu_userq_in=
 in;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; struct drm_amdgpu_userq_in_create_gan=
g in_cg;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; struct drm_amdgpu_userq_ou=
t out;<br>
&nbsp;};<br>
&nbsp;<br>
--<br>
2.56.1<br>
<br>
</div>
</body>
</html>

--_000_CH1PPF2C6B99E0C5DFBE6D74CE2BBDF23D9FF4C2CH1PPF2C6B99E0C_--
