Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E61606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QjzGgDtO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D05710E0DD;
	Wed, 16 Dec 2026 09:17:41 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013054.outbound.protection.outlook.com
 [40.107.201.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3BE91125F9
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 09:17:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iVlVLvGArarMuTg3SPR5QijzgNvaoX5NxFRMiSmWYvDQoFsMOHmwmQ8k/3Jiwj69jgh9CqtB+UO0Lm4flaxWKYsRXRgDpU9MUwQlBqM9slGU80RdjeumEWSOm0dzAh0OB75yfgb9zs1AubBxGYoDAQsmBpU3zV7dNU1s4vfdWQAwvDLUzq7RT6AaYNGR/Zgcc3sJsiKAADorygy5wbCOSipAUIK1gB7d+km7NDlDjajk1dejTyeKq+p4ddCiBt97LAvG7C9mTUOOAMH999Ojps3gJjgS2v7yU8h76c6rsOL/i8am9ErYkg0bGYCHYDVfutK0aK16cd5KBoJzOMPECw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4MBf172JMmmlV1qvIQDbI8YrFmVVL8L1b3f7e8iGwpo=;
 b=i0xipwHcIKDveUZKURc8H5YoqCYfAsrKm4IfvObLKALH1qy6edsv5bmcg2v0W41bQfFfs0ZqHmP9oVaEtIVaq2FheeaqKJVULYnLvOwPseTxg6U/MqrnRfV/0sBS5lSBKJkiaLKqOSjtg/UYYOG5I5l3g6awLmp8JUkMczXUSZMp+9+xeVrFj+rGgnzcswvjz03zh/F95gfwdxKJzpXkm3XRZo4Bcywac+woMn9mpW1FrdYg0OrvjPHgJ1fioYhU+neA3gs0FwoaW5QLJgvqGm/s3mWkAfLLSjuESumPjZccaFAABRMJCPUKA+JeVTDTE+Eu9LuvH7GVpSHp9CAoLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4MBf172JMmmlV1qvIQDbI8YrFmVVL8L1b3f7e8iGwpo=;
 b=QjzGgDtOmB284hVOV1qB/KvtSS/GcG1YGXXDhktwKt73pn2Gb7iW0KHGSdvfEm1XDJwMIv4VVJjD3y03YyB/dQgihj58tTfHOfHy2AMAuerS1QVimnchcE1bd80p66HAOyCqZd2JymiGGSBsUzT/iNofVO1w/3Qc0G3W0bJmUEU=
Received: from DM4PR12MB5152.namprd12.prod.outlook.com (2603:10b6:5:393::16)
 by IA1PR12MB6187.namprd12.prod.outlook.com (2603:10b6:208:3e5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Wed, 16 Dec
 2026 09:17:30 +0000
Received: from DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d]) by DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d%3]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 09:17:30 +0000
From: "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>
To: "Zhu, James" <James.Zhu@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, "Indic, Vladimir" <Vladimir.Indic@amd.com>, "Zhu, 
 James" <James.Zhu@amd.com>
Subject: RE: [PATCH 28/28] drm/amdgpu/uapi: bump the profiler version for PC
 sampling
Thread-Topic: [PATCH 28/28] drm/amdgpu/uapi: bump the profiler version for PC
 sampling
Thread-Index: AQHdgM84b/OUyjh6d0iFSoQCV/VG+bdfehVA
Date: Wed, 16 Dec 2026 09:17:30 +0000
Message-ID: <DM4PR12MB515294B90C8CC1537519CD52E35E2@DM4PR12MB5152.namprd12.prod.outlook.com>
References: <20261130133117.3281156-1-James.Zhu@amd.com>
 <20261130133117.3281156-29-James.Zhu@amd.com>
In-Reply-To: <20261130133117.3281156-29-James.Zhu@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-16T09:14:28.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB5152:EE_|IA1PR12MB6187:EE_
x-ms-office365-filtering-correlation-id: 20a13dd1-0547-418d-0cf6-08df5b55693a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info: ChvsVRFoIeKz6IEaVj6s0KZFXrh23Vr7POnQe7rxVuPRYXfsKggqjM+e5n3zq+9WK16C7AqOeEhH1FAx62IONGU5VEmhJIe9CqlkWARpj2MJaz9HLgljCh/kU28MavHJxzwajFq6sVfTgHZZ39MAFfnkim0J32pCJ5g4IkOqQXTtHRqaYzOY/Ux/zzLKff9TR4HDF6z2IHHFKVXWMccDWmZgwK1ZA14tsEgxusIgmRl+rcK4Pn4tU9S3bQIYNZ0kYfl6PMP8llXyh71ME+7u6zjh/af4GjpaNtpUV/AdiQBQTwtrtflQsy8x2k5YF4RdTeOsjzEuJkVZC4DgZAfoOogJa1zSF0BuBBYar1j5rYGNXiBJzJIyfZZs4sw+IcHnXMNUf1sA2QyGVKlaH2bSCOCMSXu6ocFkbBannfaIuUYidKJm5ueagp2jrFS9JnFD6Rd8tTKa8QKyz+AziczcPuTSJiJQHAJz1HTiy+fTv0ctdKExNbB3IPGJgHRAtZhvSbyAk5nEwplGNEAy1SylCk845qb9YqJPPMgcJ6Nll2Th8vUtYIn4x5V551hXtlPLmRi2FedIw5s3mCq0421aS5ty7fnPSRZUra1vNfX9M9rsrA4X6jwUPLltSofGlnwtj3df/a8AvZALqrMjv9EYyRzKrSpY6Ff8crgcE9EuQbn+YQCoFj4bqhopIHakC4i12sw7K0TiBE5Ih9QocPZW+NlCvfc1Cy2XZgtBq8V0sEM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5152.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?aIYjmTBfSz3RcLs+8plPU0j80XhoPiTaVce9md4VbreqvDIPs8bcZbtguGG1?=
 =?us-ascii?Q?ie1Gu5QE83kkKYeqJMLgHQOaM/nQZA3qdW9mK8puMqHRbIb08wZRJvdJBsP8?=
 =?us-ascii?Q?2je0QiGO/W5H0HyrZyQn1PSgdQd27hPg6W1798ckz2ciT98jLECN44K2xtpo?=
 =?us-ascii?Q?Tmzrn3OyIKUCC89YeRLvWWVRWBuPkIGAI5Oss1wTnETYu63a+OdJuDWRa/aU?=
 =?us-ascii?Q?mWf/KPH5hTKBGUILrJ9k0z9Bvru6UmQTmnoVasVgdsGRwuJrLzatuaEAMW68?=
 =?us-ascii?Q?vKGTNSn6/GvZvs1WHHF2gIVZOtBw18klbWCyvC15iwBysWG9H6XiaQezFReu?=
 =?us-ascii?Q?jzCtdhRw3noiUucqzziC/2nMIZrMbe6IBT+pEsFqeMmNJMeDO1MwsGuzYt95?=
 =?us-ascii?Q?fjQ2WeU7ZoVDRBL/TiTwyfsLEWeoIlS9/uwbK3u/1vmaeXOzB1nbZzxYYjHe?=
 =?us-ascii?Q?dTMpsogo1BYOQJXWwylgYd/gtx+2eExtps0XIWl/5FRLpA+UIkv5u1cHaW2R?=
 =?us-ascii?Q?WP17WmaupJpbB0oSgJXcvC9MOreK634qrP/2TOwYfGnS8yDJAPNoGqR5CQeB?=
 =?us-ascii?Q?ITEIyKlHupr0iz6Ij+XVrm89fbQxZKmVKui1aiplfClUpfHFnMny3LScE5zb?=
 =?us-ascii?Q?ZcKozX3UiQxqwLzMqSDdRM1aFnu58nrYCsJYjVPEviWSSjDw7LevJWzCyOkU?=
 =?us-ascii?Q?tUyRPpN+ME2XvqHp9ENtu8akXiQtQAUnkeW2xMtMobJ9epnBPdfjZNsq7I/e?=
 =?us-ascii?Q?Gh3kuLPyi0fIXJoVf8v2L8SDboXw0/00o6V9acpOYcupkoL85LHlhf/fuDjS?=
 =?us-ascii?Q?BxnGBvsBg0et9EAYFoevtRTUn8+wLyO+IcSDngc+wkGHNB8lvvVlDJ+z0UT6?=
 =?us-ascii?Q?XRxCYjNibq6wtOmaGqE1rh49xld1L/Ovhagb5OpeksvgUnn8b39a/UPzn2fZ?=
 =?us-ascii?Q?Ozuyf/E4HhOPuMMw2tjPPXlk9669r/HvMK5YZV7B+nDsDOm+MfxEiZeF1HC8?=
 =?us-ascii?Q?WWguhZq9FgdsAMfZGFl6Cq4NkoDe96PR+Y7oN2LpwpAZQFY+3BqR+Y6GAVpQ?=
 =?us-ascii?Q?ANjGZJrA8yHtBZ3wJBcSbmc8Maz7i1nQcU0caO/r+gLS+2nZiwHAZSHBn5dz?=
 =?us-ascii?Q?IGiV6SrVQba6H7dOYk/1w1TtF1gGL78hKoa56Bvjt0yFtCuQefzSorCR6oiT?=
 =?us-ascii?Q?fGwtMuD4D3hHX3KfdSp9wHKf67hxrvn/NDyfl7XufBmf9Y9YC3GFnz0EjDwu?=
 =?us-ascii?Q?kLOnmUB0o2IghzXfoiwH8rtIoNQsmTQ4/y/b8O1xdTG5uegJ8u2REoxoPYa5?=
 =?us-ascii?Q?fjPSMpZrViS2A60yyptEGGfvgu/QMGCyN8QLSV7D3UP+XdkVjrtJSQ4Oh21O?=
 =?us-ascii?Q?cfsl/et3yhNoi+QX74wLULvDLgC57MgaSpCsrxw/yUiA/NZ8Z/TGkvOY7jAu?=
 =?us-ascii?Q?sQYsUxvuIfUXTWRexo+m0mEC93J9BLOjbmcwIpco2o/YNWPkw/Yd5wZjX+Pj?=
 =?us-ascii?Q?nSSGU89da4oUa3rFlICLQ70xd6cGFpRaLoX4V3XNd/9187iA0GQM302KF2+r?=
 =?us-ascii?Q?pCbNk2CxqL2DE5H8fDbHTwtIEqNiCp0QsKijL/pHuhCn14UFA62E5oUJM8Hh?=
 =?us-ascii?Q?YRiEAHn34XRejMDNNplXNi0zc5dwj88ITMqjKT8iOrbG/BtmuDuPEJ3SjnHl?=
 =?us-ascii?Q?BphcyuAjrfI4A7k4QkE74vj0NSoItFNY+Zp9QbeeC8DIOUeL?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5152.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20a13dd1-0547-418d-0cf6-08df5b55693a
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 09:17:30.5567 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: n6HMDj0KpoHdMDSUUNDvEP/ASbBssvqrJIwI7OZhsrkjatgqptscZmOy+1y5z8fotqH+YGpHeQRlA886OR8dvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6187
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

The PMC series looks good to me. I created IGT tests to verify PMC enable a=
nd disable on existing and newly created compute queues, including queues o=
wned by another DRM client. Both compute-queues and multi-client-queues pas=
sed on Navi31/navi48 with the local fixes applied. Feel free to add my tags=
 for the series.
Tested-by: Jesse Zhang Jesse.Zhang@amd.com
Reviewed-by: Jesse Zhang Jesse.Zhang@amd.com

> -----Original Message-----
> From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> On Behalf Of James
> Zhu
> Sent: Monday, November 30, 2026 9:31 PM
> To: amd-gfx@lists.freedesktop.org
> Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian
> <Christian.Koenig@amd.com>; Indic, Vladimir <Vladimir.Indic@amd.com>;
> Zhu, James <James.Zhu@amd.com>
> Subject: [PATCH 28/28] drm/amdgpu/uapi: bump the profiler version for PC
> sampling
>
> All the PC sampling ops are implemented now. Bump
> AMDGPU_PROFILER_VERSION_NUM to 2 so that userspace can tell that
> AMDGPU_PROFILER_OP_PCS exists.
>
> Signed-off-by: James Zhu <James.Zhu@amd.com>
> Assisted-by: Claude:claude-fable-5-2 checkpatch
> ---
>  include/uapi/drm/amdgpu_drm.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/uapi/drm/amdgpu_drm.h
> b/include/uapi/drm/amdgpu_drm.h index 9425be8612d2..95aa20a52bab
> 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -2047,7 +2047,7 @@ union drm_amdgpu_ualink_handle {
>       union drm_amdgpu_ualink_handle_out out;  };
>
> -#define AMDGPU_PROFILER_VERSION_NUM  1
> +#define AMDGPU_PROFILER_VERSION_NUM  2
>
>  enum amdgpu_profiler_ops {
>       AMDGPU_PROFILER_OP_VERSION =3D 1,
> --
> 2.56.1

