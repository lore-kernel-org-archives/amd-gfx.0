Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A312606A327
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Xqx9Rs0a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A07810EB53;
	Sun, 13 Dec 2026 20:01:35 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010059.outbound.protection.outlook.com [52.101.201.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90CF010EB53
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:01:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x5wlGrrEzoSHBAdxFmeSJ76yvO/fyIfJb/Xtt1i3ZeVlv0oEuZak3Dsh5xcIzQ5ml/Acr2yuFiWBOwMDx4szoiLecnL9bXolIZJXZKTkN9E08kTT9//S5Rho3Q5USeYvjelQqqWL/UlnxT3yW4cHP7EAvsptVhwufnXf866ePHM23ZlgTCHHlHT1x/0PRJmTT3Wh1cMuTe3Qsh2dJDb1j9HeRNqx4fFKjlbNmuQCqKMcxpgm9PAwY9bkYE8sI7Lkyyj02PL7cKGrjrngGbiFmdVpi6y6zKSkPdDeypyAdxn84SYnbx3UmvG+EcC/WPpGTjtaRZQjxTxE/gLGrcoEfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fb6usojqn8J37T9uWT6YiafnrU0Tez3d8a0Gg8QPvOE=;
 b=IlWF/2oshzmw4NRqKzPmrU9buECWGB4oOV1UqbkOEYO21XetCp3IkEgOeGbClzgsXSNfFjw5f6XZj8+lYCQzyAuJeXMUJGdFggmHR37vtyoO3wiyLd0VswXY8yHFxXKxP0K2gi/a1sesunC7uBT3VlAvJpK8Hd3A8LbV0aM1D65sjMVN4faWUK4OCIonfMT4gUgiQJNPNmntRuW0yhMzaJ3eQhBm1ra7Uj5vioQBsmF2lOO6D663dUbMseWboC3zIIc6TDEQWpcCXbEWT5NseS2QkFKXfgecNlYZNh5BgS6DMrk0SlqgyRyDecx40x4VXMQo2dFU5Amw7pxeFJESfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fb6usojqn8J37T9uWT6YiafnrU0Tez3d8a0Gg8QPvOE=;
 b=Xqx9Rs0a3YmP3JzptHyQaiG8qum1Z0BCMxInn/tueuGDDmG9OPI9d4GqMFrvgOc0G/4kPDkkC0Vcg9sVfZPjNpmBp5A+pF7mwCv/iotwk+XzKrlEjmRj64q0W0PtmQeIjOoSpOBAD/WNH6NnyjB2ULBI7dVCKs9Ejb1NBb/aABw=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by BN7PPFFF39339DD.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6eb) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 20:01:13 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Sun, 13 Dec 2026
 20:01:12 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v4 9/9] drm/amdgpu: expose NVE firmware version and
 hardware info
Thread-Topic: [PATCH v4 9/9] drm/amdgpu: expose NVE firmware version and
 hardware info
Thread-Index: AQHdiZ33el4xjV46zE6d7tXFz1+UILda+nKAgABegMA=
Date: Sun, 13 Dec 2026 20:01:12 +0000
Message-ID: <MN0PR12MB597867C73B9EB842216298CE95512@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-10-ruijing.dong@amd.com>
 <sashiko-outbox-266822@kernel.org>
In-Reply-To: <sashiko-outbox-266822@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-13T19:13:52.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|BN7PPFFF39339DD:EE_
x-ms-office365-filtering-correlation-id: 630d9527-ae11-4f58-e51d-08df5953d6b4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|4143699003|261009223327099003|261009221227099003|261009220027099003|261009221727099003|261009223027099003|6133799003|38070700021|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: v1G0qyGsanxeLaXbJvo4gtLAyYNgQPN2oVK+KzZel4iPhh5kwN3I4Og1k8pBmA/LtZmvsTEVL6UgG7tgFpKPdyavaiMeCw63OByQgEFvlKTsSGAk88fjIBNBSZ8Ty8HSwDK5G1F2nLL8sXHZqJPx0dMC4eo4AI8tv9fyoejOHEo7N1PLu9lppk3XO/jO/ZFatoZLsLvfxEuuOwAVXm1Ju8gg3WtwNyl3tq4bIjSWq8KrY66RN8X6NNWcZfozNOB3RWW9hb6RDKL8nGFIw9G6VtcY+x+1ZKtt2khbodZJfWI+Iqs+sQOgIjJGwDC5yxzJqWKaWGsdAwd0muqR4A5wmVyRgKhvPOwocgZlM/5SYK3sobfQ4cPGcEwWT4zjPX77qrpKLojUgC1qd1UiIXeyoOWlfDytoWRM3F3Hzg8BjRDmu9e0GW0qTMFQJ9TH6/T/35ahUUfoDLH53dCGxzM5aB0tKmBkLn6VUHI6WWEusbEi6r8CvgjDkRAfusExcLSyI9HWAGj1+1FrEVuEUiKY8+9pQj+YIM0dB4pgvy0vOhhef2RrEC/ih7KSNfmzv18SjIJ+01L00JT3bwAW5rvbD4QGpjUMr8kp2l/9YpNW6OclJW5x3k703PFRPs3acxD2eCBlLwBA1uhlwZm62TcKbjVQSTm6oKSq73NuhHOApAY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(261009223327099003)(261009221227099003)(261009220027099003)(261009221727099003)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?BMfIgxnL94R9uNcM8awlSGPJ1xJ67pfRKEJqigyPmVx7sPE1l8UotzEzOhBZ?=
 =?us-ascii?Q?sh08+aalreLcHNEaVOJdElNAwbd7psw8/Gdb0ccT2ttsuhAtEdePs6UH9nIz?=
 =?us-ascii?Q?ouOJw9hU3ANkP+BvyAvkR3Q6OJZCQruwyL/eV5cBMI+oDQC6VSsrkHrm/lif?=
 =?us-ascii?Q?cEPSyJWchZVke9x4n7vXmndnWuNiGVAMBLok05LIh+GH3fzehdW0hojGpdg8?=
 =?us-ascii?Q?Ox/uwPNxi5wexaXrvKj7d3UQkTVmoCNdXNCEXd0qk8s+sGQtG/eJ5Rr1NWIz?=
 =?us-ascii?Q?lTDDjmNPXcmlY0CebJaosIrVF4yoOj+QHUyMwmXT8XcdQ3ZCorh/clKNzNcJ?=
 =?us-ascii?Q?arSaQsxZ+v56E/mE7wjxzmVjk3ApnCrorGGH+tju4Bxf8EMLojhHXNcCjQ1a?=
 =?us-ascii?Q?KBUWKAvaSoyVjry7aAbZbZY/9vOYNMBW2LB7ruQH5na1H2ithLUlF1S18h9X?=
 =?us-ascii?Q?obYpGVDStJUQh81+gxwlqOn8+wQ5XwUVMYfmgdnOL9izvJWVPrP5p9jT3AE+?=
 =?us-ascii?Q?ateSuordiLyBRKU8T9Ae8+MEbLBvKeUW3ImvYKX4YMDZaakznq4q7Xqn6kj5?=
 =?us-ascii?Q?zDvaRphSyAuVtYjlJ2/o1ERJ287A555qh0/G4tZDmlYQHJwxiW1toATGFB7w?=
 =?us-ascii?Q?RMuFB2ey+TZ2/hph1A5NQp2yf+4dk5Chp6wh5zRDCdwHmujPuYXzv5hsoeU1?=
 =?us-ascii?Q?nMTf921w2KYsHJ1IEROJuheufp2fsOAX9g7i4D1nyJNStb7RB2sXQa0pc1zT?=
 =?us-ascii?Q?OSvhyMBaYZTMEeNZl/azIkoJB3ID8fzKicBzHurDGHulokvZw2Tij2hAGdZ8?=
 =?us-ascii?Q?DelmgtCIZcMzUhaonD/D6/p5H5eVWDkhN+ziIeY/h+57CfoMC2KHxdz+PFtj?=
 =?us-ascii?Q?xSqmIXreB2kMvF1OQeDeLKDJofIWcsTOLgI/O3HeLYZVcX2GawsJPcV6hrNW?=
 =?us-ascii?Q?tdTFPYGDRrQ8v/UTp8zh2P3CNN5RN1dn0J5LD9bxTGn7OFYorml7/a4Pnv0J?=
 =?us-ascii?Q?wlu8aJ4QLXCRDImO6uo5DBVZQ2WntWVVIoAHScVRkL9f2reRwj+A8xkXioge?=
 =?us-ascii?Q?MC6eALsaT+FhZNLVR2ZKXxjXNDABGjNlWNRhuRdPU9tigtljDMAzzafBBPf3?=
 =?us-ascii?Q?QjB5PwXLi1WmFN1uE0NRJnpYE4PcOgvGWZUAanT+GYh6LIv1YFqk5EjQxkXL?=
 =?us-ascii?Q?GbQxeWWMRsPJ3do4xfymw8/ix9ysnYPSzqIh8OdKcL7fhtXhOIvgJzuAtR3X?=
 =?us-ascii?Q?G71cRefdE9gsAXFoRyc6vrPLHzUiwvch+Ei6jmBeF/S68nlU4b4QVwdvjBLw?=
 =?us-ascii?Q?KH7vcWy8Lw8kS2AQIg1+IxK2Z4ShfhDKpJToTdM8V1YB/1P6hqDAPjkGMSkp?=
 =?us-ascii?Q?28p1ohwqGspsqAARHiIJcuy4ZOSNfMQPp1YA9xYdvUlA/iy05pWiQ2Z4D0YD?=
 =?us-ascii?Q?CgzOJIuVWLIYHl71Vvb1cU2QNXjPJfJwCVUb69gNxVC28Z5RNgwbv1BR2Zb4?=
 =?us-ascii?Q?HlNO3Rh0LrfTLP7Jagpl80qeiYlUMYRKdqVqGSJKvNaLtMwofldAhjYnCCkU?=
 =?us-ascii?Q?Vjssv7saAKQZdJh6+1YrqOV347khuApUtK3p7HMrHlrbQsFiLDHPzg5BxY9Q?=
 =?us-ascii?Q?gj5HCvaXRN5vdl0emIbcynAr3KUOOO+yqxmsGbIdp7NSGIGrFYBdrK5ELdHj?=
 =?us-ascii?Q?F2C+tgapZAIGQFs6aIROwG3oRQskkUYU14kbhnWE2kFGLLIr?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 630d9527-ae11-4f58-e51d-08df5953d6b4
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 20:01:12.8892 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9OwNIozYLShMcYc6v+kTexpMwXdI0OGByOT/4r7Yx6Hxaf32JnVx7GOoRgCEuDs8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFFF39339DD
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

On Sun, 13 Dec 2026 13:35:39 +0000, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/amdgpu: amdgpu_hw_ip_info() misreports NVE rings during
>   suspend/reset

Right, v4 started to clear sched.ready in hw_fini(), and suspend calls
hw_fini(). Will be fixed in v5: suspend keeps sched.ready set, as VCN and
JPEG do. Only hw_fini() and a failed resume clear it.

> --
>
> commit fc61e2bf6cf0c9a3e3f0626fda6626165794c9a3
> Author: Ruijing Dong <ruijing.dong@amd.com>
>
> drm/amdgpu: expose NVE firmware version and hardware info
>
> This commit exposes NVE hardware IP info, ring counts, codec limits, and
> firmware versions through the INFO ioctl and the amdgpu_firmware_info
> debugfs file.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_kms.c
> > index d540ed1f365ef..641fc23b623c8 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
>
> [ ... ]
>
> > @@ -586,6 +626,28 @@ static int amdgpu_hw_ip_info(struct amdgpu_device =
*adev,
> >             ib_start_alignment =3D 256;
> >             ib_size_alignment =3D 4;
> >             break;
> > +   case AMDGPU_HW_IP_NVE_DEC:
> > +   case AMDGPU_HW_IP_NVE_ENC:
> > +   case AMDGPU_HW_IP_NVE_JPEG:
> > +   case AMDGPU_HW_IP_NVE_VPP:
> > +   case AMDGPU_HW_IP_NVE_AES_0:
> > +   case AMDGPU_HW_IP_NVE_AES_1:
> > +   case AMDGPU_HW_IP_NVE_VPP_ML: {
> > +           enum nve_queue_type qtype =3D
> > +                   amdgpu_nve_get_queue_type(info->query_hw_ip.type);
> > +
> > +           type =3D AMD_IP_BLOCK_TYPE_NVE;
> > +           for (i =3D 0; i < adev->nve.num_inst; i++) {
> > +                   for (j =3D 0; j < adev->nve.inst[i].num_rings; j++)
> > +                           if (qtype =3D=3D j &&
> > +                               adev->nve.inst[i].ring[j].sched.ready &=
&
> > +                               !adev->nve.inst[i].ring[j].no_user_subm=
ission)
> > +                                   ++num_rings;
> > +           }
> > +           ib_start_alignment =3D 256;
> > +           ib_size_alignment =3D 64;
> > +           break;
> > +   }
> >     default:
> >             return -EINVAL;
> >     }
>
> [Severity: Medium]
> Can this report available_rings as 0 while the GPU is runtime-suspended
> or resetting?
>
> DRM_IOCTL_AMDGPU_INFO is listed in amdgpu_ioctls_skip_resume[], and
> AMDGPU_INFO_HW_IP_INFO does not take a runtime PM reference or
> synchronize with GPU reset.  Unlike VCN and JPEG rings, NVE clears
> sched.ready during runtime suspend (via nve_v0_5_suspend()) and reset:
>
> drivers/gpu/drm/amd/amdgpu/nve_v0_5.c:nve_v0_5_hw_fini() {
>     ...
>       for (int j =3D 0; j < NVE_QUEUE_TYPE__MAX; ++j) {
>               if (nve_v0_5_queue_active(j))
>                       vinst->ring[j].sched.ready =3D false;
>       }
>     ...
> }
>
> Because amdgpu_driver_open_kms() drops its runtime PM reference before
> returning, a client querying AMDGPU_INFO_HW_IP_INFO after autosuspend
> will see sched.ready as false and get available_rings =3D 0, causing
> userspace media stacks to treat NVE acceleration as unavailable.
>
> --
> Sashiko AI review * https://sashiko.dev/#/patchset/20261211183129.3936196=
-1-ruijing.dong@amd.com?part=3D9

Thanks,
Ruijing
