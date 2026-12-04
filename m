Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDD8606A68A
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 19:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jUBFnKOb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A27D10EC68;
	Fri,  4 Dec 2026 19:02:13 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010049.outbound.protection.outlook.com [52.101.85.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28A3710EC48;
 Fri,  4 Dec 2026 19:02:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gQrdEVq0Yoc8hfneZfz2f3ujgxc5rXDSLPZg2tW5gKKMz1RLX9tgrcRwmi4IxPekh49VGIwKf0OA1sr6LSVZPR6V1hQjgI0dhMXia0XQtXzYSr2p+yHWp0rwdjyyRlvGaowI5XJqOvWwu7P5yh1o1llOXyBCdJpQT5kHaakuUFC3b7wswmC15Pbw0xhaqwkwHOGSkBnfn/VfpMgwfrWJ1qr4eAV3EcXK8sxtQtb0CVYrUMAGhq6MPig8z6YSjSHYUCCre5rI1/ybj+2mb0CbBl9bwAVXB6tkon0q+TNOu7tpQit4i8h10qJRrnXou93Y4gNIUx1qhcYCIh8aJ8sevw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gNX0JgPnJ4uHnlxoAxNiylF+ddEj29la3+f59h69QH8=;
 b=da/EnfmvSOV9qO6cUqxKzTx++aaWbx6pz4VTdnq8x9GRcv4RmZqO05MUbs0I0JDXQMqANINGilxlTyC+ikXjBIjTd61BLZNc/gbQZmsf+dT36QpmmIMejJeMRsBjTrC8GCagKkKFnWHev87m4IO1fyUsAhKP97AXgAIIaZYRfCh5SKktFlcE/tEenx6bgDd3ZNs0BnYQRNalYn0TDk1wGxbbg7s65s/rJNS+ouSj6cXCDVSYADYSQV1l9JqmxsdlPgwGosA0wOEQh11BiHqlKuPRNu76JY84Ufb6xCqZ1c0s4igr8F9crxfnNqb5XOrcoaqroE1vMmQKYfSJElxBeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gNX0JgPnJ4uHnlxoAxNiylF+ddEj29la3+f59h69QH8=;
 b=jUBFnKOb9dwoNI50Mwa3C7StvWWV4M2QCz6CQnBvQYWKhAYNMZYmd0CK5AdoDAAqkE+yvFpQQ1sDBo/9dsFPNOdkS0HtttjJ+fgoiKwzzNSjllKGk6JtWT8HDHNs8/j9gwFVoAy/bTdmxDqPzRcdy8P9JeU2yWLbKi6EmUUXahE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CC6PR12MB857392.namprd12.prod.outlook.com
 (2603:10b6:170:204::17) by LV8PR12MB9269.namprd12.prod.outlook.com
 (2603:10b6:408:1fe::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 19:00:50 +0000
Received: from CC6PR12MB857392.namprd12.prod.outlook.com
 ([fe80::9e09:3754:6864:b256]) by CC6PR12MB857392.namprd12.prod.outlook.com
 ([fe80::9e09:3754:6864:b256%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:00:50 +0000
Message-ID: <e9f6c298-fa74-4829-8554-a248e5fe77b1@amd.com>
Date: Fri, 4 Dec 2026 14:00:48 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: Fix three kernel-doc warnings in dc.h
To: TAKANO Mitsuhiro <takano32@gmail.com>,
 Harry Wentland <harry.wentland@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261125193813.2444470-1-takano32@gmail.com>
Content-Language: en-US
From: George Zhang <george.zhang@amd.com>
In-Reply-To: <20261125193813.2444470-1-takano32@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0038.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:86::9) To CC6PR12MB857392.namprd12.prod.outlook.com
 (2603:10b6:170:204::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CC6PR12MB857392:EE_|LV8PR12MB9269:EE_
X-MS-Office365-Filtering-Correlation-Id: f3b48a07-c75f-4eb0-49e0-08df5238e9aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|18002099003|5023799004|261009223027099003|3023799007|22082099003|56012099006|10067099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: iMV4b2/tVZcEpCFh7w1VWYTmq6NmCuaPXJbLg+do/TbT8dt2QQg8fOvhDE3LOZl6lbdJQYmVj2k/Qb/aps60Z6Rik5haSk1ZoaIy+lUiHxlqREMYDMxENvB90M/WsumxmBhWLRurSWqjT8yWq5Cw2sR5bUHEfh/j7vRLlv5PL1JEAZVkRytu+usahWMF4JybgZaOm2yMLgRFY0StaRyzhBj+WY18aXHvZ3ntWTdS/hHp3mcJPGyjr3QE8MomcKcs0drr8YIIduuMCjz4wlYgTl7rNMIfSnh6Dfols/LgfhNkA++YliUNX2ahZzgaGIojYAZ+oFjkYQFvFcxOV11fPKO8eNPIjMLO+ttFnXVmTWbNnt7EnChWrPn432KZEHfoLvHYzSi5WhTAsY/+6Wht3fvX7qEmzWsPsDXR1nT+rkbvlXAaWnk5v71esRUe8qFnfJ7JacdDFTfRVoJeKNKVETHraURsVx0GN1LFNA93yBfTD99cUQsZv9REhD7SQwIx4irSmb1koaCSC0xLGvCmj1z/MRuurZfqm8kev7p9y9z7GRvuSIYffYnBtfeLTg7s8UGbOgRtKWR0SMnjjDXpGz6rSKhgDurGtZ5It/2Ots/ds4JnAjdtKHU9Jp/a04s8GjYuGREQ1fu183gIqxJhRGqWyza3UPpG7t/1Lw35zMY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CC6PR12MB857392.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(18002099003)(5023799004)(261009223027099003)(3023799007)(22082099003)(56012099006)(10067099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MHV2cGlWMFpxamdXWXR0UUp4bHFJM3hpZmNha3FvM1Jjbm5UaHNjcVpNSGlB?=
 =?utf-8?B?UGluWUtaZ2RaL0Yzci9SNHl3ZEJ4TFVkNUtpSFByaVY0a3g0bnovY3lQWkZP?=
 =?utf-8?B?SXovVEhibmdvSEUzd1E0NG5SZENDTUlVbjJCZUttNW81WVJ4d0xvRU0yWE96?=
 =?utf-8?B?TTI4U1Y5WllBdTNqOHp6RHd0eU9GaGxVeU40ZUR6MFc3ZEZMZ2tzbC9FUXFv?=
 =?utf-8?B?bWNKM1h2M0pycnVjS2JvVSt3ZHBkY3pwcUltNVpkd2xxWU9Bcm9oZWtKUlEw?=
 =?utf-8?B?V3dVRnZFWWhoS1ZFaS95azQ1ZnVGNmZUR2x2MUtZUHVFblRRdjg2a1JtT3ZJ?=
 =?utf-8?B?dFcwLzZ6YTViVG1CNmQxTjhtcTEvb1h6a1BYTVh0VXIrNzlyNG5wdGJaRnlC?=
 =?utf-8?B?WFdiK2IycnIvcVRBOGRNRXNrdVhramdUcmZoWDZsY0tJMTBjZjRTUWplN3dQ?=
 =?utf-8?B?SGRia3ptcUJPdm14QStZK1NsVmtNNXVWK281NUdPMmxvbENWUmgrOEk2ZkV5?=
 =?utf-8?B?QnFqUkFkNHRHVGQzU1BuUXk5R05zTEtvaEhEakNYSm52NW5vNDVIRVErK08y?=
 =?utf-8?B?RVFwUlIrcXEzZ2h2Z3ZUcjdoUmJmUGFHN2pJbFd4T0hwTkN4WjdGUkk0Mjh6?=
 =?utf-8?B?QXFSYTV3U0diSGs1cGd2ZUwzRVU4eW9tNXNwWlBMbENjNlFDTHZrQXlNY3ln?=
 =?utf-8?B?Rnk0MEhOUnE2QjhIeTNSTzQ3NmJMUU5IY2dPclV2K001bFVlSEZqM0JSamVk?=
 =?utf-8?B?Vnc2djY1TUR2bjQwWXYvVzFnZjV6N0t6UkZUcGxLREQ1ZXlnSVZlYVV1VmZh?=
 =?utf-8?B?YUNicW0vNDZIdzFmSkloOVVEMktNYmcxY05JM0JzQjJjUlpmWXpNdTNFSldR?=
 =?utf-8?B?UTB3YS9zaklNWDNSeS90WWcwRG5YT0s5QWk5SHZvL3R0VTlLREJJaXhnREhx?=
 =?utf-8?B?djQvSDA4cEp3UGxKRXFPa3RMelhXWC9BelZkcWo5MGc3cU5Hbkxza0o4d0Qv?=
 =?utf-8?B?U3k3Y1B0Y1pwbnp2TWxPWDQyc3l5V3JuKzliblBETDlCaDh6RWRXSytQSGYz?=
 =?utf-8?B?SlRnVGE3b3BkSlhnZWRuK1hQV2c4dXpXWmZ0eGRzS29mbCtUQlZ3eXU5VjEr?=
 =?utf-8?B?cU10OTJPeEo5NzBrLzVtMHRqOXVabjhKRkhYRXpaaFc5dFpVUGpsQ3o1Wk1r?=
 =?utf-8?B?eU5UWkcyMVVqZTkyUm1pOE1mUyt6T1hyVWp3QXQ1Q0VyMGxHc3RFTVh6QUpJ?=
 =?utf-8?B?OXJlQXlReXkybGJxK3RrZ1dMMlFCdWs0MEI5d3ZxZjNFbWd5eEYrT1lKNHcv?=
 =?utf-8?B?VkFTdFlvMWVQcFZEa1QwbUppanBnRm94WWhER09yUkE2TzNPUXo3cUkrN29u?=
 =?utf-8?B?U21GNGNqNUNBN2gzS1dRSFNiL2tldVhVM1J4Y1QzTE9MMkwyTVErMHp5OHZO?=
 =?utf-8?B?akd5K3owRkM1aUxtUFo0UkNHQnBGZ2hMUG55emVlR2Z6aVM2aVpBeVVqbFdw?=
 =?utf-8?B?ZFR2Y3ZIZVUyMmxpeTYvTDdOVGw5aDE2QnBYZmFFZDVaYmxXMVcrNFJFOW95?=
 =?utf-8?B?aG5aYnhXVXFhWnFHcTJBa0gwVnNvRHRGT0JXb1lmZFl1MUtETkEyUzZJZnkr?=
 =?utf-8?B?NGFRZ1cwNnMrWHVBYW1RK2d2RWZSV1JhclhieS9JV3RxNE5KMFA0WVZMdVJt?=
 =?utf-8?B?MWVnY0dNd3lpZERNWjkrdXBhaGljR285TWtTWjRMeDdjcENyeDJSUE1qYkRo?=
 =?utf-8?B?VGlxaE5BUHhpUFMwUmNNcFZLT2VLU1ZaSmlCcHV5ZERQcW10N0IxdWl2enNO?=
 =?utf-8?B?MEZXQS94TUdCcTRaS2h4S3FOaE9BM3hOZ1JvWDRXQ3d0cTRSZmxpRUM1WURM?=
 =?utf-8?B?RkJRYkFWS3hHMTcyZEFFTG1zVFFrbmorc1pxb2I1UDZCUmFsbzR6eklQTUdM?=
 =?utf-8?B?elVsdzllQ240SEszSUZTVWg2Rnl3aEUzUmljcy8yMGVqWS9yZ1RrN1UrbHFC?=
 =?utf-8?B?U1BjWEMvN3l0dG9TMThuSWlrcXBBN2xTZzBlcXFPNDJQblVEK054djBHbU40?=
 =?utf-8?B?R3FlOCtoR3NQYVk1ZW10S1hhVExLQ3JtSnlldyt4OXNzdms3RmNSMUp6T1My?=
 =?utf-8?B?Yk02Qjc1ZlA4cWgybXBRM0NQbmQ1ZVA2TUcxVVpYL0Z5ZzBkRzJTQnlnaWlK?=
 =?utf-8?B?aHVoL2JKdHdvVUNROU5CbDVib2hCUGh0TUJsVytYdHVXTTJiN0p1T2NudkFT?=
 =?utf-8?B?NTBWNjZHWlp5c1hMb3lZbGJoc2MxOS81RnFyYmVkZEhrK3V1dTNyVm9hM3h1?=
 =?utf-8?B?bGxkZ3lONnpzTW1IOFBYL21mbngzUHczRFBjMDdCRWhyWXluZ282Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3b48a07-c75f-4eb0-49e0-08df5238e9aa
X-MS-Exchange-CrossTenant-AuthSource: CC6PR12MB857392.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:00:50.3051 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MvFbmIeIcgXDDIMrc8kpNUDjKRhz9+grXmrcHqrg2S3g/FnUQ3VVtYBof96onzcKiA4UInVIApU7GMfx5Hkthw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9269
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/25/26 14:38, TAKANO Mitsuhiro wrote:
> kernel-doc reports three problems in the DC interface header:
> 
>    Warning: dc.h:329 struct member 'max_gamut_remap_coeff' not described
>    in 'mpc_color_caps'
>    Warning: dc.h:2225 struct member 'u' not described in
>    'dc_probe_status'
>    Warning: dc.h:3883 This comment starts with '/**', but isn't a
>    kernel-doc comment.
> 
> Describe the two members, and turn the comment above the panel
> polarity helpers into a plain one, since it documents no symbol.
> 
> Verification: kernel-doc -none drivers/gpu/drm/amd/display/dc/dc.h
> prints three warnings before the change and nothing after it.
> 
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>

Reviewed-by: George Zhang <george.zhang@amd.com>

> ---
>   drivers/gpu/drm/amd/display/dc/dc.h | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
> index d3c484f45333..b8b2af988b71 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc.h
> +++ b/drivers/gpu/drm/amd/display/dc/dc.h
> @@ -314,6 +314,7 @@ struct lut3d_caps {
>    * @mcm_3d_lut_caps: HW support cap for MCM LUT memory
>    * @rmcm_3d_lut_caps: HW support cap for RMCM LUT memory
>    * @preblend: whether color manager supports preblend with MPC
> + * @max_gamut_remap_coeff: largest coefficient the gamut remap matrix allows
>    */
>   struct mpc_color_caps {
>   	uint16_t gamut_remap : 1;
> @@ -2207,6 +2208,7 @@ struct dc_probe_latencies {
>    * @valid: true if a measurement was latched.
>    * @measuring: true if the hardware counter is currently running.
>    * @type: type of the probe that produced this result.
> + * @u: the result, whose member depends on @type.
>    * @u.bandwidth_mbps:         peak BW in Mbps (DC_PROBE_PEAK_MEM_BW).
>    * @u.latency:                min/max/avg memory latency in ns (DC_PROBE_MEM_LATENCY),
>    *                            stored as struct dc_probe_latencies.
> @@ -3880,7 +3882,7 @@ unsigned int dc_override_memory_bandwidth_request(
>   		struct dc *dc,
>   		unsigned int bw_mbps);
>   
> -/**
> +/*
>    * Panel Polarity Control
>    */
>   void dc_link_set_panel_polarity_enable(struct dc_link *link, bool enable);
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f

