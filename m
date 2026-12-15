Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56196606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 03:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=W69LGbU0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E71CB10E1D3;
	Tue, 15 Dec 2026 03:32:36 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013061.outbound.protection.outlook.com
 [40.107.201.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F9BF10E1D3
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 03:32:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n4IWUeD7oW13aDMUEf3sfLBu6Xerx0UI2BJ7CfiFF0irzFY0P7NuNFAyXAAPyZRBcGc6e9GWufLCxSZxdqHfxT+4wgAoH7H/l/Oo8xi1ecfSfltvG3s9nz6l6xQp3IaftiNTd4dh8hEGzmKxzaT77RHNmGteTGAoqWknS9RyWZcMbmDZZXExiZYd55cguPjMRxOvg0R8byRuaHrGdWj+Qo+XVUZ+mYiHr0MIYvz7XlPaoz8yirAIRNu0AYkW3xcxv5zkQLtqoWHcouZXlZadjTkeId0pRx7XMV+Dmelp1Rp8kABKlbaaLRFSkWISjl/imQTgJFgjMTZRb7GJ4ED4XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qWE0UPIRDQKuCpmJhzY1uAvUQMIex8UxodFG0lFKrus=;
 b=JDkUMFVFyy0bKbSZwzWjyLX/2AKQCy6roZDANQk6Al7E/OcJdCkw5//CUlRRhd5O05vg9ylBYDXf9PkVt6WFd4NEVC33i4hU0G9uOYAwTNCZi/a9tfVfhvO0jF/W0Zj/ur+03Ghs34GJtBr+a5ATld/9ATlh3dvpd1k5XbmLSA+lCiu7kcLeYRT96OzQ+8bC4aXMZM+vgz6ShyYFiLOxc5Xp2uIQA6AAQJpYc2lXxAf5pfulnm0fAZUmvJyDMwY4Rgoa3NdHyD19ZJDpoKKadhcsHbMPtAT8cN0aEztLNCX8pmXwgIAf0dgIydy7bJZ7ENZxZdej06Gve+9z95taDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qWE0UPIRDQKuCpmJhzY1uAvUQMIex8UxodFG0lFKrus=;
 b=W69LGbU0tD+lfXXe7RiYyNEfCUTRNhe7NAWRzNtZeP2gxamT/0oolo2u/l9jqJaWxiJCr1eWjWaOs2svtWG3c7Ka/x8Uo39sA5C1risHIs7h5GZSOrkDmU2pSdf401u5s7aZ0nJgLdoAEXJMjmGa2kNxnurLu76mpzJVWVsIsWs=
Received: from CH2PR12MB4168.namprd12.prod.outlook.com (2603:10b6:610:a8::7)
 by DS7PR12MB6262.namprd12.prod.outlook.com (2603:10b6:8:96::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.10; Tue, 15 Dec 2026 03:32:26 +0000
Received: from CH2PR12MB4168.namprd12.prod.outlook.com
 ([fe80::762:c8d0:c9ed:ebcd]) by CH2PR12MB4168.namprd12.prod.outlook.com
 ([fe80::762:c8d0:c9ed:ebcd%5]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 03:32:26 +0000
From: "Yuan, Perry" <Perry.Yuan@amd.com>
To: "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Kuehling, Felix"
 <Felix.Kuehling@amd.com>, "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>
Subject: RE: [PATCH] drm/amdkfd: Update the perfcount bit on existing GFX12
 queues
Thread-Topic: [PATCH] drm/amdkfd: Update the perfcount bit on existing GFX12
 queues
Thread-Index: AQHdiUtAlOf0i7w3w06JZtMHjvY47LdddvFA
Date: Tue, 15 Dec 2026 03:32:26 +0000
Message-ID: <CH2PR12MB41689347A121A5D09249E6869C5F2@CH2PR12MB4168.namprd12.prod.outlook.com>
References: <20261211083949.126838-1-Jesse.Zhang@amd.com>
In-Reply-To: <20261211083949.126838-1-Jesse.Zhang@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-15T03:31:26.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH2PR12MB4168:EE_|DS7PR12MB6262:EE_
x-ms-office365-filtering-correlation-id: ed7a4994-016a-4c3e-7772-08df5a5c09f5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|11063799006|261022105027099003|261009223027099003|261021121427099003|38070700021|22082099003|56012099006|261026140227099003|18002099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: nnD5DJCEKrv3QS3YcHt3+qB9ZS3UvhifHi3nbxXy/hl4JG5uO4YRAp+gMJnVGT6X52ZwFOz3t0linHpceLqIS84P52zXCa1dj/TrAbdnsphQK5nWxm9ftb3HCwTlXL3UMCOB1U8MbSIPQWhQXjVJIAKjVJULjuJdCHD2fhy8d0DcvvJoYv/LP9qI5AxRu1q1phlyXjVxirh7GgxTerv83uRzYVf+gJBdE7cHQYCRx1mKcQ8Hjs4H88QAjHslr3xkXAtk35TGi3kJml/2UQdukGvj3UfbZUp2IpZ4Annr1ykZETs03RmwBJdIagqWRILz9vu9BDjZf8VosJsv+EM+TARedwYh5aIEOr18RPi7Y7i8OG0wtykZSEXO/yVfygRVUUzFTeh2pwpceWu7aNOAENHXaYsfi+RoyISoknVfEMGX+ZvoP4jRa7GMGpBMBjU+vWvJO12PH8VkQLzcGR8TRJEnTEb/5B6r5oq50lPxFk9EIumEYDb5KnSnh0qkYDh0k9JpjohkEaZD1Lj1lGn9RZWE4bL4hVtMlqC++70G4tEO5XrD/XsJUSF5gPYj00Pz/bGkt1aa3G9j9/pAGEnGNLkHrI8SEde2XJdSbe+4EWVl6YGj8is7wVCQyzIyYR8SXTr9Yt52yKep6rXL3yh+SmysG0UcE3LBvnU5+IrlImC3rRPge2DgtmsgGDt0SSEDsBA1yhe1Ne/dPDVNwhLD/P9IirFuaVgngriMu5qfzRo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH2PR12MB4168.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(11063799006)(261022105027099003)(261009223027099003)(261021121427099003)(38070700021)(22082099003)(56012099006)(261026140227099003)(18002099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?QQ/M7A1k5/k9NbOmZCDKJ/nAM6leCK5gpTGhpC8EeOH43LagSzYzLCWkv3F8?=
 =?us-ascii?Q?tE/r3RCquyZkggFD8mFFvWC6kMmHm3/axqPdrkPeLEesqt1kcGI/TzTxbB6T?=
 =?us-ascii?Q?DwY0T6O3SqWebUma4quFPT/hgY+VduElFIISGBc95j7CTQ21zD45VXbzTaFq?=
 =?us-ascii?Q?H30g8d3Bxg+Fw/odrSEnaInLEyBe5HtUZVmDkzp8a9xXVwvyEDt5PypilZX/?=
 =?us-ascii?Q?1A8GPrBNcYg9jBVU4iOX8ssozDeto+kOL9+ECtnVxcEYjEHDyFWFaZ9LujNC?=
 =?us-ascii?Q?uY+gH84zCd6H8MNLt+CEArEa/nGs13BzlbvVo297sBZkpAvEHYhQ9KgexLWb?=
 =?us-ascii?Q?r7nv9BNzsC1r4TlvU+30DbGLDTvpyL8c1SIZQLEJfijMOarU962cdebZzOHt?=
 =?us-ascii?Q?rWON9mmjz2/XwlEcvqH+waPq8seJHaQ2Z4syjPvoXVJLQFpK8uhERlbqD17q?=
 =?us-ascii?Q?L4KSkDPHFNu1kfDwwLnGxlBCMAnTGYahlP0sL9iMRLXlM88cwGnIvX7JgQ3U?=
 =?us-ascii?Q?DA31TSbPmlacalY2Jh/qKW3BENOVH9LnioXQYPDc+7CgoOvNqpuHSgHBHEt0?=
 =?us-ascii?Q?3MEEOdB7hhbm/4w3aVFbwCt72FA/AABxK6Avd1harjJ12ic+4jRuRJ2dIgXM?=
 =?us-ascii?Q?XNsKcVp1xH5gECQ+/wI3hSrOKd7pxnSyAOd5npe6YN9em5p8farFmWw5FxBI?=
 =?us-ascii?Q?N6iKz57wnSSb9u7bW5Vu8s2qTDXcycZOYiAzZJ/DB6zKGHo6A6nYWvYfpdtQ?=
 =?us-ascii?Q?wyGf3UH0A8IcFjDXh3jxx7WIZzjY8p1IZUVNs9zNGAYuEA9G86EXnoqj5kw9?=
 =?us-ascii?Q?Lmeb/eMDub/FQHuBkRUokAk6JdV4KsacoxqzLRiz2R2kzCStoWZsNbPFIAf3?=
 =?us-ascii?Q?JPteBGE3foQ3XAUmomdd8nZCVFrlvAwWNU47tXq7OX7HXFcRTA+/n7mmoUS7?=
 =?us-ascii?Q?eS95q/vy9OmHPr2QscQpyeLCUJDsriV7HVFsLK2i1IA8z4RIJPpzqp9IqWW7?=
 =?us-ascii?Q?cqdcg9pAm1qhmaRUnoi8CMeRfdHsAQMFW332UbKvwRWdep0OZXySyMd/TXFD?=
 =?us-ascii?Q?TEAnapnwcSgaNw5CtMd2wJ3/mfw0oDcNNnRHKFyIaZIEoIxGpkfUf3JN6PXq?=
 =?us-ascii?Q?you62I1nsrG8OxwCEJ6bXkOXp4TG9q2fpVkHf/WDcsCxgcDNSY0Yqlbb27jB?=
 =?us-ascii?Q?ym7lfvbwob/eTUsFKsKfH1R+URsYVUKHHQR7dWg1fxvf6UAIZpEkj9L845Q5?=
 =?us-ascii?Q?617cIUz60NnDZYAJ2OzqLeb4DynsWHxkaWHWBAtXNr24czHG8bPTh3l21HLS?=
 =?us-ascii?Q?3bG08f2NVFAC77UBFsDNTQH0AlV+o6i8hnPkw5ydy0Xbv8GjcFKzowbTR6WO?=
 =?us-ascii?Q?t8BwWFE2hgYmIzRcBhXfcwzxaf+PH1eklrTJ5ZzQHXyDb2fgXQV9EwSBvl5a?=
 =?us-ascii?Q?zM+GFXCKutGRKRJ921cgDXhmDBGGozMVRgAEr0dwYBzDzqRLtGF+2qSUheSU?=
 =?us-ascii?Q?WFrm0QVYTeEyd+Z0Vo+nxW4lVKgUv2IpaN4ukcUC6KTuDqDFw+AJfOTaAeEm?=
 =?us-ascii?Q?1WSVdKngQXHBDOzzYL1DtWQjstvepRljw6jGBCABZRcV/V0XenoUmjC5okIV?=
 =?us-ascii?Q?18uJZQeS5+5U8ZBl1IxykweBfXUF7QqlSUCLTNV18CJoCLnRn6+m9Dt0RFWP?=
 =?us-ascii?Q?GlguLv1WqJwV+aUQ9Ds2j4t+pm24/xgLpr0jhpt44TYXnjNi?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH2PR12MB4168.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed7a4994-016a-4c3e-7772-08df5a5c09f5
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 03:32:26.0224 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: URryQBEhtavmZz9Sd7XmSwvgoDIX97xFfmYGqfiMlbXsBKixONSONSKPk+E5UlJW8ZJRr3KFLNDIqPL7k05Beg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6262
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

> -----Original Message-----
> From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> On Behalf Of Jesse
> Zhang
> Sent: Friday, December 11, 2026 4:39 PM
> To: amd-gfx@lists.freedesktop.org
> Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Kuehling, Felix
> <Felix.Kuehling@amd.com>; Zhang, Jesse(Jie) <Jesse.Zhang@amd.com>
> Subject: [PATCH] drm/amdkfd: Update the perfcount bit on existing GFX12 q=
ueues
>
> GFX12 sets compute_perfcount_enable when creating a compute MQD, but
> update_mqd() ignores the perfcount flags for existing queues. Handle both=
 flags so
> enabling or disabling profiling updates those MQDs.
>
> Cc:Felix Kuehling <felix.kuehling@amd.com> Cc:Benjamin Welton
> <benjamin.welton@amd.com> Cc:Perry Yuan <perry.yuan@amd.com>
> Fixes: a789761de305 ("amd/amdkfd: Add kfd_ioctl_profiler to contain profi=
ler kernel
> driver changes")
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
LGTM
Reviewed-by: Perry Yuan <perry.yuan@amd.com>

> ---
>  drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
> b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
> index 1d9b4890909f..42587dacd48d 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
> @@ -238,6 +238,13 @@ static void update_mqd(struct mqd_manager *mm, void
> *mqd,
>       if (mm->dev->kfd->cwsr_enabled)
>               m->cp_hqd_ctx_save_control =3D 0;
>
> +     if (minfo) {
> +             if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
> +                     m->compute_perfcount_enable =3D 1;
> +             else if (minfo->update_flag &
> UPDATE_FLAG_PERFCOUNT_DISABLE)
> +                     m->compute_perfcount_enable =3D 0;
> +     }
> +
>       update_cu_mask(mm, mqd, minfo);
>       set_priority(m, q);
>
> --
> 2.50.1

