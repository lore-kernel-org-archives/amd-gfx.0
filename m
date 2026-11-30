Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED58606A325
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 21:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ImrTgTt4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A250810E2F1;
	Mon, 30 Nov 2026 21:16:43 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013064.outbound.protection.outlook.com
 [40.93.196.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA7FA10E2F1;
 Mon, 30 Nov 2026 21:16:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GzoxHSAF8N78cH5AVKfWVuPq6wL0SbuNdX0jm/IuY5UbBN5xBjDzVy212RaWeOtCVfI6BHtFR8wIrQpoAE80oUvgXzF4M2JB6futzC+VTfYgJ4XVTIStQnrwXsxihySXbR7Rkb1Cw8ZOYRG37abWM7zkfVS3+smZYYwHL21/UDPZuLBDW5kgQxAsFcJgWUVibvQZDwUiLGh66yJ6HQ7+QY/zQGySXyo43LyRQZpxCXgAc3hGzfvTTq+cDq1OQPMQlBk5bR6xT2tZPi7FdWhOiw3inAAwdMcnApqRl3HMU6chxsmyrD2RWjzsmXhYW/Mf2/NrU8K8y6B5zUhjtie/EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eQvOxViuIFYD8SNPPj33JRt0s7k5g7/3pKsGsC8JZPo=;
 b=q5HpiaKd38NoDtMdkboxQFFAMC7v1KVa/0e33GeyKw2KAaP39VYyBAeecuSdHetIdno/RybguBoLGSSvViNctFB931hffcvmuHOv0t1XIc5l5DKqp8Ra+iuw+kp9tuZXos9UubmGruGRaEGFsP4bb0ksAFZ5g53AWZ/1ByyEanLsP7nKoj7jjMG8pWWU4gSWgxlHmXCvQ5qTvTcCQaOfL/Apte7/SN5YEZc7To3ou7eHlLj3Jrh1336zNlE4NZnpQ66z7Q/4aDllPn0P2WuuPPtuNCEkj8UP68HxsYNZR2cVpu/td56sGZi8ArrJCk+AgWzlMGx5pEt9mwS66FTL2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eQvOxViuIFYD8SNPPj33JRt0s7k5g7/3pKsGsC8JZPo=;
 b=ImrTgTt4Av7ovIDBtP3GgUJYR3OwUVkQhxZ4BovQg70JxpYpMq9ML3n46Bb6finA+JZ+Y7kDdHzjvbw3/3JLrCT5CYws0gRF5ji88iO+OcjoYI3duBh7IFxyhJNgqSd9KlTSmM20ByZKHvDezKtMfidaHQqihO4/DogBzuWQ6LQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LY0PR12MB782425.namprd12.prod.outlook.com
 (2603:10b6:404:22d::6) by LV3PR12MB9257.namprd12.prod.outlook.com
 (2603:10b6:408:1b7::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 21:16:32 +0000
Received: from LY0PR12MB782425.namprd12.prod.outlook.com
 ([fe80::ec45:f423:fe60:54ab]) by LY0PR12MB782425.namprd12.prod.outlook.com
 ([fe80::ec45:f423:fe60:54ab%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 21:16:32 +0000
Message-ID: <79058ca4-0778-44db-9635-f05e2196e86f@amd.com>
Date: Mon, 30 Nov 2026 16:16:30 -0500
User-Agent: Mozilla Thunderbird
From: Harry Wentland <harry.wentland@amd.com>
Subject: Re: [PATCH v2 1/4] drm/colorop: Define Gamma 2.4 and 2.6 and its
 Inverse
To: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261119195158.2546927-1-harry.wentland@amd.com>
 <20261119195158.2546927-2-harry.wentland@amd.com>
Content-Language: en-US
In-Reply-To: <20261119195158.2546927-2-harry.wentland@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0011.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:85::26) To LY0PR12MB782425.namprd12.prod.outlook.com
 (2603:10b6:404:22d::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR12MB782425:EE_|LV3PR12MB9257:EE_
X-MS-Office365-Filtering-Correlation-Id: bc320aa1-f5b9-4561-1854-08df4f2734e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|261009223027099003|261009221227099003|22082099003|18002099003|6133799003|56012099006|261102123227099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: jwmC7hTiYFN098+CdIVrNnjDFmdmiR2ERYtgi8O70+HBX/KlcdZ4zS/KmqlTVXe9dSC4ikPHaI83G7ZF6QEN8KQV4NJvLfK/HuUrTnHskksNLFXdb1nl3UJQKGWiMwCkS0xKcICtuJrVIT5W3bIbbzgCH5Mf5h2Jo4fuOMl3x9uEjIjKjdyyc76vjkbqvcuBVWAjxTtbmgBCKUuGRytErG7OPUnThs1rotBWuqURDncCznno0ByqGZmyxAWOtLNQA+0jjX58w3TjB5haZpkOXj4+gIJz3fMYGTPuD6LiBCeEprlXP/cSoxQLAplCCl+ObDNgBK5bd8wuQ+Qv+3JB7aABuK48t1Npyq27FlvERIVbXSZ1eilwdPB8KwA68BMSTbNf+hqQdi56P739tC2XG2syoQKLhhESZiDSKCEqdFQhR8EAiyXc3ORB0FWoCjUQDBLxgcqg3nEnyCjE5kJSyP3FU0MFsYkD1skkhiM6MbNhc5wwkWHu/hlP1ouBpf+PwHcNJg7N+99SZ/CHTefDR3B3E0Y0DilpqZVnyWmkMI2GeYbp6xMOfizKjUnrWXns6lAorQod+PdKG+g4gAGQ+Glo7csC3DhJKYx5ubUfN2lG8RBLZKQxwtNixIiNQAb6zJaoYZFL8JnYgqJxD02WZon2HmWtRiENwJe5kjW2dCA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR12MB782425.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(6133799003)(56012099006)(261102123227099003)(10067099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bHl2U2prOFRLMjNPSkZPNDNjUzRobVpQclVtcncxUndLbHlCOEFCMXhqb1E0?=
 =?utf-8?B?eTA1QkNqTkNVcnYrdFh2YythK2JWZjRLaW9RTlNjK21GS09waldDZ1B6R1U2?=
 =?utf-8?B?M0xpVkpnZlU4MlBhMm9BLy9OSkNTTm1DeVpvTGpmODBxY253VXkvSmJvTjhr?=
 =?utf-8?B?N3V4Z0w2d2ZxTnY5aUZjWWt3R21LZUFRSnVVQm5nNXcrZWxPb2krUk0xMnp4?=
 =?utf-8?B?Ty8wLzh6ZU1KK25xWnVONW9SSGRJektudGtwZjRHODdHQU5mb0pnbWxuaDFl?=
 =?utf-8?B?dFg5YjI3ME1mcG1tbDJ6S1VRaDgzSXE3Q01NbFg0VHROeEV2Y0RnUGVWdHVn?=
 =?utf-8?B?N0hoSk9ZTDlGNFFqVjN4MzRFSzV6bVpDMGFkeXowZkJPQVJNR2s0WGlKZEVy?=
 =?utf-8?B?dDBtQ2lBNVJ1UGNSZ05RMm5uRHNzSDNjeXlmOE1JbDAveVk5bStFMUM0UFZV?=
 =?utf-8?B?T0FEcEF0a0JjZ1VXaWRZSmUzVTFJOEFIRnhmaGpqNDgyWWNrckhraUVjL3ZQ?=
 =?utf-8?B?dzdaV2M3WW5uRzNLL1Y1Qks4cnVNVGtFYlgwWUFuMXVGV2lzdmRXUlJhWElI?=
 =?utf-8?B?RmZGbTZBVkxrem1neEpyakIxc0JLeUoyNENtZjA3OWFpK0dqMEtyRjVtZ3lt?=
 =?utf-8?B?Ny80ZmxOQ01ZTnIwMDJYRjZyaDJPWkY0a0Vzanh1TjNSQnFNNUJRNUZVRG10?=
 =?utf-8?B?WkJMMTNwaXBYS29PNytNTjRMTjlOeWNHYUIzVXp1OWdPVmU4aHFYMmpNMGlE?=
 =?utf-8?B?U1haRTJOY1c5S1p6WG5zM1cwbEh2MGRvRHNyNStwbEJjdGM2S0xoZHFvbHRk?=
 =?utf-8?B?bXFSRlBsWGRTajI0THR6WkFKL1lOOVJBMFpxVnNHWWJPUFhlOFhMSllDL0hw?=
 =?utf-8?B?ci9Xa1ZzSUtCbGhubXVrUEM0Skl5clJUaWRqaG5CNHJLVERtM01uYkVuVVBk?=
 =?utf-8?B?ZURRdjdmOWNCUFhDYU5EU0tHQkFhV2RSdHlPRjlaT2gwb1lRck5LMVF0ZVJS?=
 =?utf-8?B?dm5yUWJTTStWNmNrY21aYzByQ2ZwVkF5TjR1T2gwNklaQ05lT3hJdlU3K1o5?=
 =?utf-8?B?WTgxS2ZLcmkwR0pZSmJxQWJ0SElrK3hZcHNvbEhwbzZkTktsK1B6c1FtNjhB?=
 =?utf-8?B?SG41dEJEOUhJaHc3UEl5UE03QkNYQkRaU3JKS3doSmtZckhSMGU4OEMrbUtt?=
 =?utf-8?B?M2J2N0dSZ2JuYkxZVjNyV21nQytZdFVDbWFLSC9qdUxyejhNVHFjZlh2c2lw?=
 =?utf-8?B?MnRZTDBEQUtEeXAzVERPbmtJaDFOWUFDa2tzK083dUtWd01sSHZxdTg1ZElQ?=
 =?utf-8?B?T2FmV25YNzBIQS9mUTJEV05UM0sxbWhiRk9veFJiWml3SU10M2hKbWtKN3VO?=
 =?utf-8?B?M25OQmlHSzk4OHhNUGEyZXhnMy9wMHB5MjBKYy85N3lEZGRRT09acFN3WkVF?=
 =?utf-8?B?ZURUYmNxeHpVdGFtUHZGbmJ5WmdRRjk5M1VxaWNlZFNvcVJEcHUxam5rSEIx?=
 =?utf-8?B?enlSZ1YrQi9RYms0NERaay92enRCZFhvU2d0L29DRXNramRHNUh0NytmSU1B?=
 =?utf-8?B?bXJUdXV4aTJ6NXdCVU93OFE0MzlnTVBOanZwNG9URmxaRkpCZ0VSQmtKdzRM?=
 =?utf-8?B?VmFqSzBWNVUxeDFLN0gyVFJOQnoyQ29KbVIyUTh5REVNRVFBb0x0MjhTei9k?=
 =?utf-8?B?U1kzTFlPd1N6ODZURWVIQWlkWmFOelczSFpiYXRsS0FDSC93NVMzSXQ4N0lu?=
 =?utf-8?B?b0dTY2xxYkFHVVVpKy9UZE52M3VXUk1WcTZiK281RzJMU0dpZHZTTVY1Y2RG?=
 =?utf-8?B?ZnJoNlBIckt5d0F4b0MzdW1pZ3NFQ0N2MEsxRTN3MGpwZG1aQ0JNeWRBbS9K?=
 =?utf-8?B?V2EzMWkxSWJyM3BsMjRZZUtDNFdZL1lLT3JMbDR2NC9HQ0pEeERzeGU1OC9S?=
 =?utf-8?B?MHF0c2pLT3hidFRUL3YvbWhtMCtmb3FkUElQUERkKy82YzNKRzR2T09VU3VZ?=
 =?utf-8?B?S09udXhPQXdzYXpyeW9WOWhMWURQL2o2aGRKMG80UC9jbTJZSHMxclM1L1FB?=
 =?utf-8?B?d2M2N1gxbXBvMzRQOWY0ZjR0WFp2NG5ORktqNHVLdy9nbFNrL20zZmZQdmhQ?=
 =?utf-8?B?VzhKTE9UampuT3pnMnFMNHA0MkovcmRoSTRhV1pSNm1KMmRpNWVXMmNkOGNx?=
 =?utf-8?B?TjlZZFF5Nm5FTFkzODV0MFBrYU9pazNJRnFQTXBaajkxOXNtWVo5SkYxQWJP?=
 =?utf-8?B?QStjSWx5ZFBsRFUrbnA1T0txM0lYM3RDQmN1UEE5ODMwc1BDRU5MeW5xdWVs?=
 =?utf-8?B?VUNEVmlJblVBTGVnM0E1ek1YSUcwT2pRd284Q1J3MFZ2dFhYSDZudz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc320aa1-f5b9-4561-1854-08df4f2734e3
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB782425.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:16:32.0556 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SixDsX5jILKnjHTVS4+c3pB2VsJxKugypt4rkisYnhnGXuxb3xmABp2eY6r00DTOfX+7VgRZBEkkfJQ2LNjNTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9257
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dave, Simona, any objections to merging this via amd-staging-drm-next?

If not, could I get an ACK?

Thanks,
Harry


On 11/19/26 14:51, Harry Wentland wrote:
> Add new 1D curve colorop types for the Gamma 2.4 and Gamma 2.6 power
> functions and their inverses.
>
> Signed-off-by: Harry Wentland <harry.wentland@amd.com>
> ---
>  drivers/gpu/drm/drm_colorop.c |  4 ++++
>  include/drm/drm_colorop.h     | 39 +++++++++++++++++++++++++++++++++++
>  2 files changed, 43 insertions(+)
>
> diff --git a/drivers/gpu/drm/drm_colorop.c b/drivers/gpu/drm/drm_colorop.c
> index 682fcc651525..d62153fd9c71 100644
> --- a/drivers/gpu/drm/drm_colorop.c
> +++ b/drivers/gpu/drm/drm_colorop.c
> @@ -79,6 +79,10 @@ static const char * const colorop_curve_1d_type_names[] = {
>  	[DRM_COLOROP_1D_CURVE_BT2020_OETF] = "BT.2020 OETF",
>  	[DRM_COLOROP_1D_CURVE_GAMMA22] = "Gamma 2.2",
>  	[DRM_COLOROP_1D_CURVE_GAMMA22_INV] = "Gamma 2.2 Inverse",
> +	[DRM_COLOROP_1D_CURVE_GAMMA24] = "Gamma 2.4",
> +	[DRM_COLOROP_1D_CURVE_GAMMA24_INV] = "Gamma 2.4 Inverse",
> +	[DRM_COLOROP_1D_CURVE_GAMMA26] = "Gamma 2.6",
> +	[DRM_COLOROP_1D_CURVE_GAMMA26_INV] = "Gamma 2.6 Inverse",
>  };
>  
>  static const struct drm_prop_enum_list drm_colorop_lut1d_interpolation_list[] = {
> diff --git a/include/drm/drm_colorop.h b/include/drm/drm_colorop.h
> index 224fae40ed2b..5c4c763da83e 100644
> --- a/include/drm/drm_colorop.h
> +++ b/include/drm/drm_colorop.h
> @@ -126,6 +126,45 @@ enum drm_colorop_curve_1d_type {
>  	 * The inverse of &DRM_COLOROP_1D_CURVE_GAMMA22
>  	 */
>  	DRM_COLOROP_1D_CURVE_GAMMA22_INV,
> +
> +	/**
> +	 * @DRM_COLOROP_1D_CURVE_GAMMA24:
> +	 *
> +	 * enum string "Gamma 2.4"
> +	 *
> +	 * A gamma 2.4 power function. This applies a power curve with
> +	 * gamma value of 2.4 to the input values.
> +	 */
> +	DRM_COLOROP_1D_CURVE_GAMMA24,
> +
> +	/**
> +	 * @DRM_COLOROP_1D_CURVE_GAMMA24_INV:
> +	 *
> +	 * enum string "Gamma 2.4 Inverse"
> +	 *
> +	 * The inverse of &DRM_COLOROP_1D_CURVE_GAMMA24
> +	 */
> +	DRM_COLOROP_1D_CURVE_GAMMA24_INV,
> +
> +	/**
> +	 * @DRM_COLOROP_1D_CURVE_GAMMA26:
> +	 *
> +	 * enum string "Gamma 2.6"
> +	 *
> +	 * A gamma 2.6 power function. This applies a power curve with
> +	 * gamma value of 2.6 to the input values.
> +	 */
> +	DRM_COLOROP_1D_CURVE_GAMMA26,
> +
> +	/**
> +	 * @DRM_COLOROP_1D_CURVE_GAMMA26_INV:
> +	 *
> +	 * enum string "Gamma 2.6 Inverse"
> +	 *
> +	 * The inverse of &DRM_COLOROP_1D_CURVE_GAMMA26
> +	 */
> +	DRM_COLOROP_1D_CURVE_GAMMA26_INV,
> +
>  	/**
>  	 * @DRM_COLOROP_1D_CURVE_COUNT:
>  	 *

