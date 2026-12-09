Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDE3606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fnpyWs2w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6829A10EC9E;
	Wed,  9 Dec 2026 21:23:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77A9110E88A;
 Wed,  9 Dec 2026 21:23:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796851404; x=1828387404;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=iph7flE6BxKLxFu4OWFH6Qzlib1/5vHk70nEux3vXVM=;
 b=fnpyWs2wHVjtIKdT9G9Ujnl1s3Qr9kiCTEWYbxEFZKnYDcm1Rbstuaze
 C7ILyipMVYvH89251NUh83MMXhv/xz1dwZ7eip5AI91Y7JR7402nNKiPl
 w7rSOzlOab6lJTOCZrz+yFh6jQYpmj8zvrLGhYVwA49rP0vNkS18Kx89A
 Owr+IfcnX+VSOmOde2s2ZR3l58p+vXbCestJiH5Q5wFZJvVJoPG3V1W2A
 VqF3KP9w1xbhVcxzVu6gCfQ+yPAsSjYF0rvPFcAB9BGs3SDCwhh396tPH
 +/6Q7hAJDwiYJWwapEqnFn7VNbaDfeNLM2K0RtTRjVQnWbv3x7bSXynCy Q==;
X-CSE-ConnectionGUID: wV5xUo18Sb+H6w0/7AOGdg==
X-CSE-MsgGUID: vkdHPHRYSBSFswEdOocWUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="87980"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="87980"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 13:23:23 -0800
X-CSE-ConnectionGUID: wInXD/sDRxidPJt56xVVlA==
X-CSE-MsgGUID: zw21sfXSRtOjWafaBRsc9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15423462"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 13:23:23 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:23:22 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 13:23:22 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:23:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=krUbkIZ4vn0aXzu3RwwmxY30GSVXKSQHiSlXldGPrlEVc0cjUMYpvvFkN1/+1dEegX9dbM2zjOIWabOQ1KA/s8H7CJ4g/Bvin3JXLXiojIcuKweRVZcnYGLG/yOVybKvx84YM/wD80ymjARC9Vey1keJI1oQyR9ZqYkh/9avKjHQAp0sy5cIT3oG9XgT4L//DKIBeK5oMVifWE/sr3G2p5AxkPh5QQXOjvXmYKi5Hlce53jt9HtnVBz+qGITDi9V8Nz0KrLT+OZmYJYMtKI3cZVvEQgEucDiBSXnuvmfaWK83oObKq99Q5GbdGvbAlObxLtZM7BroR/CNPGGCltztw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v60ETFkTHRNsRm3m+qvTxBbNizKev71XyKk0RtVLHXc=;
 b=jKP7MKbc/Lq473xEYZJifi79qZ2bLvFx0OGUZnMKv+f0YAuY2Qy0/xQ4nXgpFu++qt7tDi4e+EWwLxS+WcU9qaPfROs6Cs/GGJbLFWf/PwHoWZrdzFlw+ZGjVB2rWJN9sTOPdRnwS4kRXGq8Qg66Y3v3z17iIIm/mh26CzbT3KZzDY6Wxs/ICp5E1UI/xaiArF+uELMUTvimyq+6/ClRYUKJ9nt0bSB++nfVSkJbU2nCvX2J7nU/ry+Ab3B7Vtd3AnDz5yEIldnSzAtQ8G1ODbvdH4bbLMifBu3usWdDXNhG/Kq82lRtgTD/7nPXKO/tcyum+AxfhucDqmsScnFs+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SJ0PR11MB5917.namprd11.prod.outlook.com (2603:10b6:a03:42b::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:23:13 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:23:12 +0000
Date: Wed, 9 Dec 2026 13:23:10 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Mario Limonciello <mario.limonciello@amd.com>
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Alex Deucher
 <alexander.deucher@amd.com>, Christian =?iso-8859-1?Q?K=F6nig?=
 <christian.koenig@amd.com>, Jani Nikula <jani.nikula@linux.intel.com>,
 "Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>, Lyude Paul
 <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 <amd-gfx@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>, <nouveau@lists.freedesktop.org>
Subject: Re: [PATCH v2 4/6] drm/xe: report the GPU type
Message-ID: <axnGvuHHEADEz+wH@gsse-cloud1.jf.intel.com>
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-4-8d301401c16b@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-amd-staging-drm-next-v2-4-8d301401c16b@amd.com>
X-ClientProxiedBy: MW4PR04CA0351.namprd04.prod.outlook.com
 (2603:10b6:303:8a::26) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SJ0PR11MB5917:EE_
X-MS-Office365-Filtering-Correlation-Id: 42f9fb56-6381-4c9b-e1e3-08df563aa17a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|7416014|56012099006|10067099003|261102123227099003|261009223027099003|261021121427099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: V6H4Qx7NC32C3xiCldTDfgtWMl1LBQtKSRfVU0r4k9T6IoiZC8n7I4252GNbUzqlnQRWwdzuVZdG/RW/zqGRBaIHeHnOAQ4+afoC6GgCcByc9DC0q/yBfko9dIhQrJJ5X0a/8FbH1AYYCGRCJ0iWV+SvaFsXeynmvzTAtPw8AvlxcSw7VbIS3ajQxDY4JWIV/adVhwD4EED3Kj6dBYu3WPdQ8Npp+S94m1xfFc81csp7an13hDWpWx6JaurJRpG/tT3cLfxYfwK8yCoJDHFFChZhXvmz/L/AYFufBjZrkg9OsayvCmW0rR0cttqCM7Ju19jWD4MyfZgVtsUcESzdsOI48I2NBwhwbj6PQm2GBIrS5bnT8+VjaGtMXP5L7Sngep43UvUwSx/vJ0XEYLIbPjveVZrywOuhqc+jedRWwkOz9asqckzERha8EDKV2F0MIlOv3qN6d/srQWYXql/EFSzQw/eddJgzjXplwLdAZ290yuoSKh0RaeuqTVAGPbN+jcPiGbLS7mSCzgG7CzufX04li+N2KJkdzCvqZ/e7feuGvIPIZJ06NBzGAKQAHkRVdJ8YNVBb2oUVVaG4r40QK/FwsnLGX3uyNB+xYtZLQP9qYYxxhZtHtVZisZIqP0r+uwLfAekBVDuQqdgzDwZki+QW8QOKQDfi0MWBYgw1Ahw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(7416014)(56012099006)(10067099003)(261102123227099003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bGirFcJVp/+wBguo1u9cixI8aA95n5QmBoHEOwFvtnsMP67Otf70mvuEeXQD?=
 =?us-ascii?Q?el2QqIbN2WKQmATZ8ZTvg0/SMRlz88zaSO7o2qWYl9QDja1zOYitt42H00sT?=
 =?us-ascii?Q?qHUZ4ayxILjNadtRJ3+YxX0UbinA3cMJPde14GqtwfP13EIkbcDcP8VVPTGq?=
 =?us-ascii?Q?y7Oz3Q1mop6uKbQfWrdf5X5HHJ4aFTmTOyq5z8luwogZsUfOaaVSzaMr/nFQ?=
 =?us-ascii?Q?mMjWnGcOjiWehJ0UanZxogO+Y4yks1zW9L0oiYXKxDOOhngWA/4M7iY6iXqb?=
 =?us-ascii?Q?M5yur13e47fEN0iHrxqSuli/vRLKcFMd9IDAau/4D7VDy9bSO/gs2PhocGlc?=
 =?us-ascii?Q?BwqCF7kvrytl75kNlBTVShnHXLRJlvmcTQ3BqImpnWwEZ7IQ+FVwsItu67eK?=
 =?us-ascii?Q?5bqc/sRyVU4Wjljz2jle7GhIFrIe4uTdE1r8HzdNGrI4EV+6Dp1DOYOulwlU?=
 =?us-ascii?Q?vzCWcWOeKvlOreAeIQpRJydE+gfM/e4WELftSxTh5xKE3EhD1W2p4tCSdM15?=
 =?us-ascii?Q?ZyhQHIbBuwG/UGp8umLeOGYqJUYu5OXfqr46DYNlkiyg/pgd4mdnLOc+vrxF?=
 =?us-ascii?Q?wbug1yBFhl5xSk4SVykZhsjfoB8VRbK6G0T5BM+6VrJJUh0qSHLOhHK3MiBM?=
 =?us-ascii?Q?wLfBz5lclyyk/0S1rVsd+r8a25RHXNG7M9TW55SIEgX6JiblDd8yEzqiQ6pE?=
 =?us-ascii?Q?JskPQx9UZFD+wpmyxr7iDBZVFWCu3aqKkGTcXwFqka1hpFQo6R03fBt6DM/w?=
 =?us-ascii?Q?waE5yBv1t1Zy26z7yLkSRXRnbg9OapSb/GM2Vpw9ZD1WmdqgD74DCurRH7QU?=
 =?us-ascii?Q?VMJGmjlsCNPFe8swZZfN2/uXMSkveVMSZh/x0kbJdHuxn8yDxUeRnglIBPUd?=
 =?us-ascii?Q?Rv+5g7771hw3bDkzg3fuF8T3j1Z+HSvq2bQtHorsKWu7ATQJZzgd3JdA852V?=
 =?us-ascii?Q?qZ7/b3jcAkW1YyiL7C1YoLqic9/fckXQNguyRlGELlIssxlCu2mBGRMyOs+E?=
 =?us-ascii?Q?kQf6b6ZKyQtdgEOD2ZvsBEq7Z1oqUQS5C5VS5VIOy2OV5Ly05nXaw1z8bKvd?=
 =?us-ascii?Q?Effwvsm+vXyATuv8B6PVAQyXg2SYFomsxf2/bOvuLabxin8ykzRzUhBPi1/B?=
 =?us-ascii?Q?4QQeclOHbQlrckOwOF4Jy/+uGLwWvSno73Vh43XwlfX5tJ2sG7VFq/iXCf3E?=
 =?us-ascii?Q?5FF7mVXTVRPsX/KQ5M4HfSi1Bffmtcv+lkAMA8q+xorLuUbvTW0xeodjtmA0?=
 =?us-ascii?Q?KETrcpMl4vj6vJcob8SnNtGG69nVFsZW+bg1MvgcUnq2kvzeUtcKKfahcwNx?=
 =?us-ascii?Q?Qf+ASkbi0XIyEPxrA198SqZySnvNlhOLWJZ0viCr+V39JucLnzr3O6SbzFCQ?=
 =?us-ascii?Q?W8XdfEs5JgYRgeIMc8MXNVsdhcx5MzIpugWllGu4QI3A8JvvmQv80aAtyNdj?=
 =?us-ascii?Q?xlYruqsoxHckAo/CAYrvGYWT4F1Y9LT8RaZuWLg7SbMPER89aqatKZ7SZFrQ?=
 =?us-ascii?Q?7BCzhHFCyip62O3xl/kBR/Kfy4ubCcufXG5O3jP3f+q/8h63gqDbjZWDwfj2?=
 =?us-ascii?Q?jJ/Hesbs+ZCgigpBl84nuOsJdY3kCy2bTA1SUx1Dll55snV10dqRpDfPDZJn?=
 =?us-ascii?Q?icVODt9MH/BuYVRLcQf0SayMyFN9lUxbgYoVR2qDJfMUD+O07lxtl9El+4rg?=
 =?us-ascii?Q?rsy5IRiKTD0gemp2ed63aUG/aaf3eNP389LlpuAfjZmicyruN9ihZ4+PS0C7?=
 =?us-ascii?Q?gDEwJlbRuIWQdcRTD/vsRReQDSaUrgY=3D?=
X-Exchange-RoutingPolicyChecked: XtgpysD/pINZeSx0W/tNAxW5ilIZ29Kli4kS9bMbuT2sgu6eMBrCYmGwNIVBoBsp1n5JirVeFRrE5QXylFzW9nX0V2OKWOf0fDChbdQfT/EV9/Ia0wd+d8HzbxYnKQj+IlA9BkFNDcNB71FCBpOnk/8epy3RYx4VZh47QAjAiZValo88TlQQOay4weKH/VQjkPsCgsU8HHqiy6T6OYR0Y2SRA5QPqPv8AgMb9QwhHyObxEvAGfgsJ30RaEuc1+V7nurygywUGAn0w6kpms43zkqdAo8cR6jOWuFUKpmyAOdnljA4yCb7RJvIAzVu/u2U4O8yDVzHlq+Q4cDxjl90OA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 42f9fb56-6381-4c9b-e1e3-08df563aa17a
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:23:12.8905 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d/kbnKBuVA/4x2By204PpPyRb93gQNi8DgW82pmS5716s3JfiuMgSOcqLNWsdWHbpLuZYGLLkrzcxQEuu9D9LQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5917
X-OriginatorOrg: intel.com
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:45:19PM -0600, Mario Limonciello wrote:
> Set drm_device->gpu_type so that the generic gpu_type sysfs attribute
> reports whether the device is discrete or integrated.  The type comes
> from IS_DGFX().
> 
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> ---
>  drivers/gpu/drm/xe/xe_device.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> index 7e6027f49a4ca..5235eaee5dc91 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -1049,6 +1049,8 @@ int xe_device_probe(struct xe_device *xe)
>  	if (err)
>  		return err;
>  
> +	xe->drm.gpu_type = IS_DGFX(xe) ? DRM_GPU_DISCRETE : DRM_GPU_INTEGRATED;

No opinion on if DRM_GPU_* is needed but should DRM provide an inline
helper to set the gpu_type field?

Either way, if this series lands:
Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> +
>  	err = drm_dev_register(&xe->drm, 0);
>  	if (err)
>  		return err;
> 
> -- 
> 2.43.0
> 
