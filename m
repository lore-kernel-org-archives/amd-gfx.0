Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88AF606A338
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 16:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CipFnvRf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E6F310FC96;
	Tue,  8 Dec 2026 16:11:56 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012057.outbound.protection.outlook.com
 [40.93.195.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0530F10FC99
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 16:11:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aKhQrarTs9a0UnRPso4KwwP6w6ssXRSjyUt3oap8J9T6NtbVze6htfAfButnP/iFa1tQG+bWGC/0WWSNEGQoV1NCw86zffDk9CTC6bdvvyhgD85gVEVKMYYfyv4AZ9SO3CMjAVgUNnm690BXYLxWBZ0NszgpQk0hP7semJghT/kd+kKr6Z+ouefr7Viffy8KLwYVwMUEXh6gF9RbkllLYadcqOLhw5uIyELfzwX3HcG4xxypesRAEr3ReQ+UBDGM3xoHkbu9LQYg1H2ZmzrWkBzd5C/aLhycgsVOIwgrF6pdpnZrnz3D+aWU0hxYuGm67tis9XcP70EChMcaGBFTUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ilSfXgtTp5l7ANVTLJxOYELEPCvlTfhR6IG6VnQKg9k=;
 b=fHGf9SzMo4nwIWvP2AxDDmijPW1LYdohpo75cyYg+ey35Yu9yLqYkBmWZhOgxJDzNJuZOAQzKrvFwAi5GcD2CV9DzqL1od6t/gDSsA5A3w03KBPG2DAzFe35z9i6JC1FQdN2zeJL/ZicGJGW1XlAh+cCQQ6cGik86wg9uEId6UYPvNzsqDuNrYyCeokQKfHwwo2ITtOJgJbyxlF1bxHfM+7sZQogjuUfXwoJgJpFGyBOFvBHQ1iKPAo1Tim+Nv20FJ5C0nxDCFFspn9avsyUL1dmZmxoJy58kYlWZaFiWOLqCQ/xvsG3jCWu6ahjVt4h3E9LcdZCF9TRpFf5cCz73Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ilSfXgtTp5l7ANVTLJxOYELEPCvlTfhR6IG6VnQKg9k=;
 b=CipFnvRfsefUvYUtDPmh8ET5y2d6VGAUk8jUP3Y0xCEyzQ9H+dzv1xhNqu15JlbIaxCsFwAWAYPS1h/GAHjlvQR6/KGAOVefEJts3jlpV5LV+SdztSzfTLDwFb6sLdVShC9BQWOZAojaNyYqmkFPQSNZM+HJW3/ASeXoltg/oWQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by CY8PR12MB7436.namprd12.prod.outlook.com (2603:10b6:930:50::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:11:46 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Tue, 8 Dec 2026
 16:11:46 +0000
Content-Type: multipart/alternative;
 boundary="------------0jNqA0ZJ1Y0jMpwUK1gzwbNj"
Message-ID: <9ccf7a30-d592-427b-ad7c-70ecc8c0e2b4@amd.com>
Date: Tue, 8 Dec 2026 11:11:45 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V3 2/2] drm/amdkfd: Fix overlapping MQD update flags
To: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, Benjamin Welton <benjamin.welton@amd.com>,
 Perry Yuan <perry.yuan@amd.com>
References: <20261208095725.2654879-1-Jesse.Zhang@amd.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <20261208095725.2654879-1-Jesse.Zhang@amd.com>
X-ClientProxiedBy: YT4P288CA0024.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d4::25) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|CY8PR12MB7436:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cf7546e-7bda-4cf5-f56d-08df5545f518
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|11063799006|56012099006|10067099003|22082099003|18002099003|8096899003;
X-Microsoft-Antispam-Message-Info: ZYfNyjEgOTHbt+OoQcspsccV9X8wwO099pa6nhTkscqwryBd8yBjNpxtxqeymTYu+AcslcM6dT031gpSWjnCxYmzG8nLMeDpe/9JuyDmTcrkdlaIP0X2vHm1B8yrO65DbYspLzlwqCoXM9bG9lu8201enCssDVvjZ8SEE72hQdexeUoiB6g8kpDRX1VEfHQLdlBL58MWjQCAa/WR08K8GTbU1Ea+aCAxuRfhMcl2EoXwXtsjzneBtCnDs1C1Dcj0fw6NXC63MkPdiaI0G23Vc+NFJreRqNHOjLx+7NmHNYNcSpQULO56b2lkweg3qP22wU3Ugxm38F0sTQ8c0CRlXoFjXFaS0JAmkWzzqG9DjAkTkq1pJmHQ9J6uIJWwuXLBp3pC8q9HpH87M6CF/KLWatlKTWk+syNi167G3OigShLz+8fyfrMutfN2VS24XNnUU7BMSsKXfgsSdphW2idsJxQw2OmmwNUXRtnucYfTtASvMDkp26vUAjHcDG+oQVsW7AY8QvNvp6F3sWBTNTXNN/8EGaYmvb5FZclXk2ZhLdpGAx0zqSz+qCTky5XIL09NjH2khOFCGp2UPc68X2sy5UpCn2aTjxHngWioFe9nXmEuvVk0ldIE5bdKq2sZw1M5zrjPxXeMEr3DG51XQCdwt7sMHfOLQjl2Xtq9CCjmAak=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(10067099003)(22082099003)(18002099003)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VllKeFdtSFpLTGwxNHJuV08wQWk4M29hZHhyVWM2UElUc2J4QXVQV0J0VnN4?=
 =?utf-8?B?TG5EU3lGcnJHazg1VS9MRGJoK0cvYTNqL3UxM1ZsSTFMQnRyYVVRVW5IS3Zt?=
 =?utf-8?B?VXdzYlpUK1NyNlEvWXBBb1pCcDVIdGJiTCt3UE4yYkh0RFFoYS9EeTdGS0dD?=
 =?utf-8?B?Tndrbno2TmZFd1lrNnJCMGpLRTlYZzREOWwyd2VPcXl4N1V5aVhhbVFyOS9y?=
 =?utf-8?B?N0NnaVEyNVBnL1lCb2IzUWpDVzJsdlo3ZW1hcjg1QUZweFdsaGFWSzdWaEdF?=
 =?utf-8?B?cEdWT0lRRGthUC9EcnBxZ0NGUkd6bHBOeE9oY3pldUtzamlkQ0ttYmcxVCt5?=
 =?utf-8?B?dUNtY0hrSjZEa2sxOHpQMTlCem81RVpnSnMrRW45R0RMVHVPcHp0Q0N2c2Z2?=
 =?utf-8?B?SXpUbGcyRkdrZVQySS8vckRsUE01MnpJRDhONWU3NzNoQ3M4Rk9aNVovbUN2?=
 =?utf-8?B?WW5uVG9mVmFTS1lGeW9CdjJDTTlEREVOSmxpeDJrc0tpa2VsTDBIdDBDd0lr?=
 =?utf-8?B?TFQrU2RhOTh2VG8rNFoxTm5IM2ZOcGhrNkNQTmdZWk9HTWJxc2d5T0JyQlVm?=
 =?utf-8?B?ZHgzNGM0VFBIYUNsUkFSTHc5Vm1DL1NUY1oxOGVqWENEWUxJUGtLbGZqdTF5?=
 =?utf-8?B?NUEwQUsxbjJsWUtlWm5QUDZCWGZ3U09RMTFtdXk4dFJvZDBxZksvV0xVRy9M?=
 =?utf-8?B?YWNnMzVadzNicTlDMUR6a3gxQ1BRcXJUVUN0K25Gd2NldkFHVHBQTk9iWTJk?=
 =?utf-8?B?VjRjVENQYmlMVXg1MzY3YUlQbXFNenkra2RXVXZ6NTJuTEFHbFF6Y3QwZ0hM?=
 =?utf-8?B?YVN5NnRMV0pvckVhSnhPZHZrNmEwTFVlK1U4MFBnRTZLenZMZFlpZUVvcnh6?=
 =?utf-8?B?MGZ5OVlCNlpHZnJPRGRhVVZUODg2VXQ4R05CZG5mblQ0UU8yaTJnL1VQU0ZG?=
 =?utf-8?B?MnY2QUxneTcra3Y1dmZOeW9Tb2RoTS9IdzZXYzNGdzVCV0NOM2pvbU5ReU01?=
 =?utf-8?B?blg5MjU2QUxtTWpGbGJTUXJOenordDd0R3FLbGp6TFgrdmorcVBTVFZDbGJZ?=
 =?utf-8?B?eFlzejVDQWQ5YjBDT09ITkk3dkZMdnlCcHMwc2toREJMNmMvS2NzcGxtQTRD?=
 =?utf-8?B?RmRaU0xZSjZjSG9YVEJqdTA1Wmw0THBHTlJ2cVo3ZDhIbnhSMGVMQjVJMldI?=
 =?utf-8?B?cEpKOVZtcFFRWDk5YVhERzNtWkhiUUtqbmtOMysyMTVudXcrWld0bTk1WUMv?=
 =?utf-8?B?OWhocE9WQ20wUXRISjlzL3lTVUdUZ3djL2J5TlYrcE1vbU9abkU1TGtTVDZj?=
 =?utf-8?B?dmdwMDI5eDFiVjh2Qko0RTE2RGkyK2NTa0xCNWlPMmt6YzJncVJad3F6NnJa?=
 =?utf-8?B?RlFPUGoxUm9yVFBnVTJmNUg2bkRIVGdaMngwTnR0djFvLzFmdnRxTDdCS2hk?=
 =?utf-8?B?U0lmeU42aEVnUDFGTGt4eVJiSnBuNTFXRjJmUmpsbWg4dDR6K1RvUVMzV3Ex?=
 =?utf-8?B?R1g0SzY3Q203TFIxa2FlYzA0Y2lHTE9vc2NqcTdxaVJRVTVNUjArZWg0ZFJo?=
 =?utf-8?B?eUdBbUdVSmpSZllNdkdWMmJ0Y252QTI1cTF5aDNXVEhEOEZxamdkSWlxdkl3?=
 =?utf-8?B?VkR5a3dqQmMyL2lCa0VMR2FWV24wOWxBTlNtWUdZYm1YTDNiYnJTVG1HZXNE?=
 =?utf-8?B?c2JkNTBiWEpaMFJtbVBrVk83c0Ftc1VsOEwwVnM3LzlKeHZBcmQ1dWNsVHlr?=
 =?utf-8?B?VTIyOXEvWXoyK2xRL1J6blgrSm9aRWdpamt0VG84N013TzdzcWhscDNFdEdF?=
 =?utf-8?B?UFZvaUdURjhhTUN2R2NhWTlMOVhzWVEyOVhMODhYNnpSNEtwMXVueWZXNVA2?=
 =?utf-8?B?M1NFdDBwN0VyNzhVM0RoSis0T3J1UTdLcjQwdjJkTDkzMTIvL1dyWXNNc041?=
 =?utf-8?B?YXZCUjh3NS81S0pYYnVueTluL2w4ZWhmWi9DSGJ6czY5aGdESVhoQ0U4SE1T?=
 =?utf-8?B?cEpCMHgxdWppd3N5cFZNMkhaOG9WcTJuWkhNVTErenowa05McUdZUVpWVjVt?=
 =?utf-8?B?MytITjg0YlUvdmxwU21ucnUzelVKSVNaSE1ad0xjelo2UGJNMlBhRmlCUmIw?=
 =?utf-8?B?OEhCeVBPRVFkNUpXTkk5M1ZsM2lJSytjeGUwaG5TQXV1WTBGNHBuMXBYNjlH?=
 =?utf-8?B?ZThzWUxqZUw5MWpWRFlZQVRoSGFyeWpSaEFSREdjaUNYOXJsSFcvRDFsSm9T?=
 =?utf-8?B?Nlh5V2V3MGtuSzFYTGV0UHpIdzJBeXB0ZmFNaHpJWGVQYXJqUThVckloTlNW?=
 =?utf-8?Q?N097WtfM6zJJBbZ8+0?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cf7546e-7bda-4cf5-f56d-08df5545f518
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:11:46.5251 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vyq7KPHuNGXxy0wOh8T1t3b38RKQfsBzqI2JEkfAyQtGnncTipd3hOFBXRsyybNfnvAKFsvds/G63povGNR74A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7436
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------0jNqA0ZJ1Y0jMpwUK1gzwbNj
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 2026-12-08 04:56, Jesse Zhang wrote:
> The perfcount flags have values 5 and 6. On GFX11 they overlap the
> debug workaround bits, so toggling profiling overwrites the queue's
> CU mask. Give each flag its own bit.
>
> On GFX9.4.2 and later GFX9 devices, update_mqd() treats a missing
> GWS bit as an unbind. With distinct perfcount bits, profiling would
> clear FORCE_SIMD_DIST on a GWS queue. Use explicit GWS enable and
> disable flags so only a bind or unbind changes FORCE_SIMD_DIST.
>
> v2: Use BIT macros for the mqd_update_flag. (Felix)
> v3: Add a GWS disable flag to preserve FORCE_SIMD_DIST during profiling.
>
> Fixes: e3de58f8fd5b ("drm/amdkfd: update SIMD distribution algo for GFXIP 9.4.2 onwards")
> Fixes: a789761de305 ("amd/amdkfd: Add kfd_ioctl_profiler to contain profiler kernel driver changes")

This patch also added come code like this in a few places:

+               if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+                       m->compute_perfcount_enable = 1;

This should be changed to use (minfo->update_flag & 
UPDATE_FLAG_PERFCOUNT_ENABLE).

> Cc: Felix Kuehling<felix.kuehling@amd.com>
> Cc: Benjamin Welton<benjamin.welton@amd.com>
> Cc: Perry Yuan<perry.yuan@amd.com>
> Signed-off-by: Jesse Zhang<Jesse.Zhang@amd.com>
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c       |  4 ++--
>   drivers/gpu/drm/amd/amdkfd/kfd_priv.h                 | 11 ++++++-----
>   .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c    |  2 +-
>   3 files changed, 9 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
> index e18c86c87d1c..22bc7dfcfec4 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
> @@ -336,10 +336,10 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
>   	set_priority(m, q);
>   
>   	if (minfo && KFD_GC_VERSION(mm->dev) >= IP_VERSION(9, 4, 2)) {
> -		if (minfo->update_flag & UPDATE_FLAG_IS_GWS)
> +		if (minfo->update_flag & UPDATE_FLAG_GWS_ENABLE)
>   			m->compute_resource_limits |=
>   				COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
> -		else
> +		else if (minfo->update_flag & UPDATE_FLAG_GWS_DISABLE)
>   			m->compute_resource_limits &=
>   				~COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
>   	}
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> index 291d7b89ca8e..c7bc4e4754fa 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> @@ -566,11 +566,12 @@ struct queue_properties {
>   			    !(q).is_suspended)
>   
>   enum mqd_update_flag {
> -	UPDATE_FLAG_DBG_WA_ENABLE = 1,
> -	UPDATE_FLAG_DBG_WA_DISABLE = 2,
> -	UPDATE_FLAG_IS_GWS = 4, /* quirk for gfx9 IP */
> -	UPDATE_FLAG_PERFCOUNT_ENABLE = 5,
> -	UPDATE_FLAG_PERFCOUNT_DISABLE = 6,
> +	UPDATE_FLAG_DBG_WA_ENABLE = BIT(0),
> +	UPDATE_FLAG_DBG_WA_DISABLE = BIT(1),
> +	UPDATE_FLAG_GWS_ENABLE = BIT(2), /* quirk for gfx9 IP */
> +	UPDATE_FLAG_PERFCOUNT_ENABLE = BIT(3),
> +	UPDATE_FLAG_PERFCOUNT_DISABLE = BIT(4),
> +	UPDATE_FLAG_GWS_DISABLE = BIT(5),

You can reorder these so GWS_DISABLE is next to GWS_ENABLE.

Regards,
   Felix


>   };
>   
>   struct mqd_update_info {
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
> index 6a9d7d31c8d4..53d7b7181d35 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
> @@ -161,7 +161,7 @@ int pqm_set_gws(struct process_queue_manager *pqm, unsigned int qid,
>   	}
>   
>   	pdd->qpd.num_gws = gws ? dev->adev->gds.gws_size : 0;
> -	minfo.update_flag = gws ? UPDATE_FLAG_IS_GWS : 0;
> +	minfo.update_flag = gws ? UPDATE_FLAG_GWS_ENABLE : UPDATE_FLAG_GWS_DISABLE;
>   
>   	return pqn->q->device->dqm->ops.update_queue(pqn->q->device->dqm,
>   							pqn->q, &minfo);
--------------0jNqA0ZJ1Y0jMpwUK1gzwbNj
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 2026-12-08 04:56, Jesse Zhang wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261208095725.2654879-1-Jesse.Zhang@amd.com">
      <pre wrap="" class="moz-quote-pre">The perfcount flags have values 5 and 6. On GFX11 they overlap the
debug workaround bits, so toggling profiling overwrites the queue's
CU mask. Give each flag its own bit.

On GFX9.4.2 and later GFX9 devices, update_mqd() treats a missing
GWS bit as an unbind. With distinct perfcount bits, profiling would
clear FORCE_SIMD_DIST on a GWS queue. Use explicit GWS enable and
disable flags so only a bind or unbind changes FORCE_SIMD_DIST.

v2: Use BIT macros for the mqd_update_flag. (Felix)
v3: Add a GWS disable flag to preserve FORCE_SIMD_DIST during profiling.

Fixes: e3de58f8fd5b (&quot;drm/amdkfd: update SIMD distribution algo for GFXIP 9.4.2 onwards&quot;)
Fixes: a789761de305 (&quot;amd/amdkfd: Add kfd_ioctl_profiler to contain profiler kernel driver changes&quot;)</pre>
    </blockquote>
    <p>This patch also added come code like this in a few places:</p>
    <pre>+               if (minfo-&gt;update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+                       m-&gt;compute_perfcount_enable = 1;
</pre>
    <p>This should be changed to use (minfo-&gt;update_flag &amp;
      UPDATE_FLAG_PERFCOUNT_ENABLE).</p>
    <blockquote type="cite" cite="mid:20261208095725.2654879-1-Jesse.Zhang@amd.com">
      <pre wrap="" class="moz-quote-pre">
Cc: Felix Kuehling <a class="moz-txt-link-rfc2396E" href="mailto:felix.kuehling@amd.com">&lt;felix.kuehling@amd.com&gt;</a>
Cc: Benjamin Welton <a class="moz-txt-link-rfc2396E" href="mailto:benjamin.welton@amd.com">&lt;benjamin.welton@amd.com&gt;</a>
Cc: Perry Yuan <a class="moz-txt-link-rfc2396E" href="mailto:perry.yuan@amd.com">&lt;perry.yuan@amd.com&gt;</a>
Signed-off-by: Jesse Zhang <a class="moz-txt-link-rfc2396E" href="mailto:Jesse.Zhang@amd.com">&lt;Jesse.Zhang@amd.com&gt;</a>
---
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c       |  4 ++--
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                 | 11 ++++++-----
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c    |  2 +-
 3 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
index e18c86c87d1c..22bc7dfcfec4 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
@@ -336,10 +336,10 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
 	set_priority(m, q);
 
 	if (minfo &amp;&amp; KFD_GC_VERSION(mm-&gt;dev) &gt;= IP_VERSION(9, 4, 2)) {
-		if (minfo-&gt;update_flag &amp; UPDATE_FLAG_IS_GWS)
+		if (minfo-&gt;update_flag &amp; UPDATE_FLAG_GWS_ENABLE)
 			m-&gt;compute_resource_limits |=
 				COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
-		else
+		else if (minfo-&gt;update_flag &amp; UPDATE_FLAG_GWS_DISABLE)
 			m-&gt;compute_resource_limits &amp;=
 				~COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
 	}
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 291d7b89ca8e..c7bc4e4754fa 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -566,11 +566,12 @@ struct queue_properties {
 			    !(q).is_suspended)
 
 enum mqd_update_flag {
-	UPDATE_FLAG_DBG_WA_ENABLE = 1,
-	UPDATE_FLAG_DBG_WA_DISABLE = 2,
-	UPDATE_FLAG_IS_GWS = 4, /* quirk for gfx9 IP */
-	UPDATE_FLAG_PERFCOUNT_ENABLE = 5,
-	UPDATE_FLAG_PERFCOUNT_DISABLE = 6,
+	UPDATE_FLAG_DBG_WA_ENABLE = BIT(0),
+	UPDATE_FLAG_DBG_WA_DISABLE = BIT(1),
+	UPDATE_FLAG_GWS_ENABLE = BIT(2), /* quirk for gfx9 IP */
+	UPDATE_FLAG_PERFCOUNT_ENABLE = BIT(3),
+	UPDATE_FLAG_PERFCOUNT_DISABLE = BIT(4),
+	UPDATE_FLAG_GWS_DISABLE = BIT(5),</pre>
    </blockquote>
    <p>You can reorder these so GWS_DISABLE is next to GWS_ENABLE.</p>
    <p>Regards,<br>
      &nbsp; Felix</p>
    <p><br>
    </p>
    <blockquote type="cite" cite="mid:20261208095725.2654879-1-Jesse.Zhang@amd.com">
      <pre wrap="" class="moz-quote-pre"> };
 
 struct mqd_update_info {
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
index 6a9d7d31c8d4..53d7b7181d35 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
@@ -161,7 +161,7 @@ int pqm_set_gws(struct process_queue_manager *pqm, unsigned int qid,
 	}
 
 	pdd-&gt;qpd.num_gws = gws ? dev-&gt;adev-&gt;gds.gws_size : 0;
-	minfo.update_flag = gws ? UPDATE_FLAG_IS_GWS : 0;
+	minfo.update_flag = gws ? UPDATE_FLAG_GWS_ENABLE : UPDATE_FLAG_GWS_DISABLE;
 
 	return pqn-&gt;q-&gt;device-&gt;dqm-&gt;ops.update_queue(pqn-&gt;q-&gt;device-&gt;dqm,
 							pqn-&gt;q, &amp;minfo);
</pre>
    </blockquote>
  </body>
</html>

--------------0jNqA0ZJ1Y0jMpwUK1gzwbNj--
