Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E4E606A68E
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 10:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=e3x73NRG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7C491129C0;
	Thu, 10 Dec 2026 10:23:56 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013015.outbound.protection.outlook.com
 [40.107.201.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C7851129E5;
 Thu, 10 Dec 2026 10:23:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OYbTeTnUJklUoov5ouS210qRbNdgWod5RTL1B4stv3RrsFxkygzyuhrwLL6JbkLHtA1psnizTwjt0oe9IFZL9K79Pc1YTO2oo11ZLv1W1fbukzgk8O2Okh9EcO4shB8rk64ReRRz0O4KFxCmp/s3GodIU0kTkd/GaJnhMjUT9caazM715OcdaShZRSrP3dzDHfea6aZHBDh312PrpCUGBbVKinonStQfDmrgsB8fC6q5Vu10caGajLXQq+ALNM47pcI+BfrpI/g7gtrhooBeH8h8QNPrM3TuQg5APtgFNYARDpymTMfrDee5gQXvve4x1YqxfT3QuJQFRgvbT/FswQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RhoaOe/NEPwd0DiGezSauBsqAsI8thgXnamam6TAr1I=;
 b=us3Jg4/PCMQxAFQ+BRqN6Wtutxhl/+yInEBg8KUFdK8CRfTu8RMHT1RJi5/RK07rc8Ut/aNPCuxT4nanxjDqLNQcMu3zi3XChNF+Y753LMZTtpqKtU2O7R0qc5yjw7Z0EU27HLXoAQR2Y3d8PyShnGU6y2tkZXSn7z9uy6jer1RAjFX0N8pTA5Wdn+n+ufzIF524eIbE01GNvYMnHp6hphCfvxf8WL3yE0IyEhe3PgDoO2wVgfR7Bs74meXIvpLfb7SwCuu9oX8IGrQYDx1O5MgRo5BoKUqYUzi7ewUamoSudFTsTFTpNZchV9RZgBjw/gWcNGtUof2ti5aFJSFdwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RhoaOe/NEPwd0DiGezSauBsqAsI8thgXnamam6TAr1I=;
 b=e3x73NRGfi7QbLeHI/fjKJzLEhz8MadR+JvjZ4Y13F0o9y1kuEUJfg/3Aij2Sn8WHtkCnFO8t/uwJcPD2a7MCQNrE9DyZ2wGtmo57ljlLJF7XnZb7NYsdMgl98mP/axgCPSapYOaRDxLtUqbMv4tDgt8LtJ6WfNaIexAiQtOFI0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com (2603:10b6:a03:42b::13)
 by MW4PR12MB6950.namprd12.prod.outlook.com (2603:10b6:303:207::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 10:23:44 +0000
Received: from SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68]) by SJ0PR12MB5673.namprd12.prod.outlook.com
 ([fe80::c3e5:48f8:beb6:ea68%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 10:23:44 +0000
Message-ID: <36d67e25-45ca-4b17-99ef-083341082e69@amd.com>
Date: Thu, 10 Dec 2026 11:23:37 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/6] drm: add a generic gpu_type sysfs attribute
To: Mario Limonciello <mario.limonciello@amd.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BL0PR01CA0106.prod.exchangelabs.com (2603:10b6:208:25::18)
 To SJ0PR12MB5673.namprd12.prod.outlook.com
 (2603:10b6:a03:42b::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR12MB5673:EE_|MW4PR12MB6950:EE_
X-MS-Office365-Filtering-Correlation-Id: aa58c98c-27a2-487f-0a08-08df56a7ab01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|22082099003|18002099003|921020|10067099003|260925022911599003|260925021911599003|260925021311599003|261021121427099003|261102123227099003|261009223027099003|261009221227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: WwGnnTEEcl/BD8sSoES+mxLnhPErBLAE8KaxX2UpFd6sykTqpH9hFytxBcLVX1YBuqrESsyXIajd6+PXMv1HCbu1W77lOzlATQmNZH1DuZ6s7fhWzpVswvfQi2ReaWlEnvXXxqZFORaPQ3y54opctPXtT8wvfbJCEGWmtj9InukWgEW5PyyeCSac9FDRWe/c/01JthH2J6E1y9YvRmcEfigOwpkeoOLKvEvQcPoWc5ouZ/+lI6Pkea1UpBJnENFp3X+YiPUK//mCv1jPAuu9MvwGyP4Xy6mlTNZ59c9jioZgP6Bo5Hhg8cc2pCtZAKebW+4u5b2aH06mFftT/7V72PCMp3/kWP0RXADK+L9nlgMFe4daeWpIhm3qegcYBDQwkD/C0osiNTtSaiLUdBqr65iDzosREaeIHSQIjRt57b8u80qJUgJROvMXDVHE9RTnvvVN5pDpkxfIf95BwjCg33BSRAxoXHBcSisbZrgavhJNSGmopOQRvU+0E4REnbqdP7AsrRzVApHGJE6/CJCpUCMMM0zuJ+ox4/f+x1eOksrmW+dV65hKNmKPQp70c6hKXy4asw/JGPABpk6f4E4nhVFBU5aO2deigNHg0lOFgy/xzWsnM/VDzU3g4hgsTC8aWzgverlJZaJDW624fIFO0KzrcEyvhnplZgnWPoMp5Bk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR12MB5673.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021121427099003)(261102123227099003)(261009223027099003)(261009221227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0pNRzFiNHRYUThreENaZm5VU0t6dzJUOG9PK0JNVFkzVG1ZeDJ2S2VEcStK?=
 =?utf-8?B?QXlabE1QSm5aSURZWWtlcWtKSE9ZSzl4TWRPQ21ZNlpGNmxIeWJDejNFUG1r?=
 =?utf-8?B?QkZ2NERuQXZ5ZVQzTEJaZm9GSHJ4VkVVR2ZlbTU5c3ZFZlRETlJuSDhTbkpn?=
 =?utf-8?B?NkVtOElHVm9lOWI1dWdKOG1aL1daSjRVaGZRZG42d2g0Uy9CWVpJNmxSQTZJ?=
 =?utf-8?B?ZjZKNXU0ZnQ0UFRkU09mZFVYeVNCRnVBeVJNdSt4SVduY3hnVkxIZ1duN0t3?=
 =?utf-8?B?VUVoYXpkS2Z6Q2FpbjU1VzFDQVBDcVY0Mk9nS2l6ZDA3bTdUMnlyOTFLZTJl?=
 =?utf-8?B?UEtVZFlqcEhwMzhsditWWEZGdjF2SDdxelhTTThCbHk4Ui9uSWtzRTJhL1pP?=
 =?utf-8?B?YkMxRVZxU0xCdHlZb1kwdVpqbFh0Wk9aQ2lEbzZGTENEKzZOS1BnKy9QSERC?=
 =?utf-8?B?b0x6cFFLMEwrUlljb0dtelJlckMvT0hqaFlrTk1TR3p0Z1VraFllN0pTUWFy?=
 =?utf-8?B?a29LYzBJUitNbHNMV1ppTFIyc0kxWnBaaTRDOGtUOWl2elhpSjNkR3hGWUFo?=
 =?utf-8?B?ZkVUWU9pbFl6WmFoRWFyMk9qZTFHNVVBUGNJS3p1SGJhTzVoMW4xKzE2TXdS?=
 =?utf-8?B?dUxZZzVtUlVMbEhhMFdNaERucmpTN3RnV2ZXRFJjT1oreUpvOHRONWt1OXh2?=
 =?utf-8?B?QWxPcGw0YmJlZzYwNUlBR2cyWEJySGhRYnhjejQwb0lyKy9GYWEwME5XTUpT?=
 =?utf-8?B?TzZtcnRSVkxYRThiNnhRVDROM0tRLzduYWREd3RSbWYzNzFpTnN4NWFxeElO?=
 =?utf-8?B?YkVNUTIvNDc1dmxKNHZ6NnBiaGQzSUljMFNCYzFRdmFleFVXU0tzY24vRkcr?=
 =?utf-8?B?N2VwWHFJVkRTKyt2bVVuVGZhTlZoRHpHMDJ5MlYwNS9JcjRNNGdwd0JNUDBl?=
 =?utf-8?B?R2k0MXhib2JSbGtpY21YSit4TDVXdXYwbmtqQkVXTHFDZEFzdEVyQldQa2lE?=
 =?utf-8?B?KzZmbWZCYUlFMlVmc3RqalVWQzkvcFY1ditOaExZLzRmTGpzU3BoRHNQZ3pM?=
 =?utf-8?B?bi8yMVA3bE5WM2RMQTloTlZRaU1aam5aWEN2WjBTZHlodXNuM25zc2JhY1py?=
 =?utf-8?B?UDdLaWYvdStJZjBORjZqUWNGRTR2dkdzTFZWem5ZUnZvRi9ua1RVMkJOcHpR?=
 =?utf-8?B?UUl2dW95YUo2V3VoNGQrWmdiQnN3YnU5d2xTdVpNUWlpUlprVkdWY0swNmtB?=
 =?utf-8?B?L01ndUprV1NSR2JSZkp3MVE1UXgrL1VvM3RCOUNnd1RKOHBwZlNiNVc3L1dZ?=
 =?utf-8?B?VC9mSTNBQktoQnhIUzFCaDZEWFVmV0tUYmgydGwyNW9XTGxLc1hIVmo1SVpP?=
 =?utf-8?B?VFNaT1pIblpnTzdXWTlVWUlLZ1cwQ0s3UVJUaWlVOGlkSWJsOGlOZSsyWlpD?=
 =?utf-8?B?MXFDeHNQbW43OXczNE9RVUNacUhrT3MyS1pnY1hQVjlvQmY3bUVlNjNtYysv?=
 =?utf-8?B?RHhFTnQwWWd5SFltSnYzbXB5U1RUMHhjNG14ZzcyTU53NDJLYkp2N21hV05o?=
 =?utf-8?B?SzlDTXowMHV6S05sSVZ6S0p6MUpiQTB1SnpPVitIZUkxaDdIbkJMQ21CRTdS?=
 =?utf-8?B?V0dLMFZ1ME5rcHpWcUNhZ0RBY3YvSGY0anlVMm82UHM2dXExYWR6dUlqbVJR?=
 =?utf-8?B?Z3dtZE1rZ3h3THJ5M1h1Yk44OHo5UW5iWXBzU2VHTG5wWDhYbFR3a1p5ZDRp?=
 =?utf-8?B?Tkt1KzFMdTJKSnlsNzVGYVV2ayt0RGFQQmhMWno0THIyTUFiaUU3cnVpaDVW?=
 =?utf-8?B?YXRFMng0S2JOWVpnVHQ5MTlEUUdNWlJjTDB3cWFFTTBicXVRdUFleTFtYWg0?=
 =?utf-8?B?UFF6YTBNb3NFZkEzTVNsV0VVOWs2YThmRmtuVThaT3p2SmRRcUd0WjZKNDBM?=
 =?utf-8?B?NjMveC9idGhMc0thK3QxUVhtSzkyLzM1TGV5MWd3NjVBL1I0SjJVUWlZVHht?=
 =?utf-8?B?QmJZYktrZDA2MHZyUk5qNXh0Mms3Mmw0TFpUeHNad1E5M0VzUTdUUHJTa0NU?=
 =?utf-8?B?N1ZWcGRsdHp2cEliY2FzNEZBeVhnMnU0eU5wUzRFUmZRb0pNdmRhRlZSZnNT?=
 =?utf-8?B?QUp6dCtoNGVzY2ZTRnZGaFJVRHR4cStLTGgzU2paVTJyR3QxRTk2VFFZdElw?=
 =?utf-8?B?RHFNOEExYXp2VEVIM3NkWlU4b2pFOSsySWxDejZXSGRaclZVZTFxSmxnSTBh?=
 =?utf-8?B?WWplSEc5USs3RVFZcHJJVFlySzE5Mk5DbjNpVVFnTFRqa1NrZmo1WFNrSXVq?=
 =?utf-8?Q?vJzN8TOnValLBUoFPK?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa58c98c-27a2-487f-0a08-08df56a7ab01
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB5673.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:23:44.0156 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PW8OkefsELo5gvF4iyneq9Bp3xOM3bDrgKWrqYx5gJUYwGYMhJ2LvKnZ7X9GkkFS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6950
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 21:45, Mario Limonciello wrote:
> Userspace has no generic way to tell whether a DRM device is a
> discrete or an integrated GPU.  This series adds a gpu_type file on
> the card and render nodes that reads "integrated" or "discrete", and
> has amdgpu, i915, xe, radeon and nouveau report it.
> 
> The file is not present for drivers that don't set the type. 
> 
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>

Looks reasonable to me, feel free to add my rb to the radeon and amdgpu patch and acked-by to the rest.

Regards,
Christian.

> ---
> Changes in v2:
> - Replace the amdgpu-only apu file with a generic gpu_type file in the
>   DRM core, as suggested by Alex.
> - Report "integrated" or "discrete" from an enum, and hide the file
>   when the driver does not set it.
> - Convert i915, xe, radeon and nouveau as well as amdgpu.
> - Link to v1: https://patch.msgid.link/20261208-amd-staging-drm-next-v1-1-c69f7abdb413@amd.com
> 
> To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
> To: Maxime Ripard <mripard@kernel.org>
> To: Thomas Zimmermann <tzimmermann@suse.de>
> To: David Airlie <airlied@gmail.com>
> To: Simona Vetter <simona@ffwll.ch>
> To: Alex Deucher <alexander.deucher@amd.com>
> To: Christian König <christian.koenig@amd.com>
> To: Jani Nikula <jani.nikula@linux.intel.com>
> To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
> To: Rodrigo Vivi <rodrigo.vivi@intel.com>
> To: Tvrtko Ursulin <tursulin@ursulin.net>
> To: Matthew Brost <matthew.brost@intel.com>
> To: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> To: Lyude Paul <lyude@redhat.com>
> To: Danilo Krummrich <dakr@kernel.org>
> Cc: linux-kernel@vger.kernel.org
> Cc: dri-devel@lists.freedesktop.org
> Cc: amd-gfx@lists.freedesktop.org
> Cc: intel-gfx@lists.freedesktop.org
> Cc: intel-xe@lists.freedesktop.org
> Cc: nouveau@lists.freedesktop.org
> 
> ---
> Mario Limonciello (6):
>       drm/sysfs: add a gpu_type attribute
>       drm/amdgpu: report the GPU type
>       drm/i915: report the GPU type
>       drm/xe: report the GPU type
>       drm/radeon: report the GPU type
>       drm/nouveau: report the GPU type
> 
>  Documentation/ABI/testing/sysfs-class-drm |  9 ++++++++
>  drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c   |  5 ++++
>  drivers/gpu/drm/drm_sysfs.c               | 38 +++++++++++++++++++++++++++++++
>  drivers/gpu/drm/i915/i915_driver.c        |  5 ++++
>  drivers/gpu/drm/nouveau/nouveau_drm.c     | 10 ++++++++
>  drivers/gpu/drm/radeon/radeon_drv.c       |  5 ++++
>  drivers/gpu/drm/xe/xe_device.c            |  2 ++
>  include/drm/drm_device.h                  | 25 ++++++++++++++++++++
>  8 files changed, 99 insertions(+)
> ---
> base-commit: d2764084563d4523cf4d21ba1655656baba67e73
> change-id: 20261208-amd-staging-drm-next-6015a363c743
> 
> Best regards,
> --  
> Mario Limonciello <mario.limonciello@amd.com>
> 

