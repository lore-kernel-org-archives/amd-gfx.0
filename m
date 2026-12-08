Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C512606A32D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 04:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WTdMyfgT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0CD310E033;
	Tue,  8 Dec 2026 04:52:25 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010067.outbound.protection.outlook.com [52.101.46.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 554CC10E083
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 04:52:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d/BT7EFI433feWlC4ReOaK733lm94KKlt0WJX4Ir8Nvfohkp1p/kgGlhgmHl3ls4L0yOGstLwmR9lhUT07voAZ+njHCl7ffg8Bk6WbIRQNOzXMyJdDoxXrJall7VD9+UsRYwQyYUpS1IFfbr4sj379k84USuV6Y8NJOCXBifTl3DxlyQdHegMHMjCTKgDVXm2pw3mXUonm67aYd1rXKQH/pxFC4A33ek8FnGF1RbOF0XS4v0+OVrPerJ4k4K4Be+9FvZzaVf8ryl0ueQ4UA0U5c7Yzhj6zRxkejffyinrWG3Mpzp6zkyUx4kkRAL3ilebRhAL0IBouHqVg6JTVR0Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IXQ6FQMUw00oMqI2LWpdqGRX8XxWZHoeBSns/Vt98rE=;
 b=Iv6bZeBlbrreGlRzas7DQ9DmYyZgxnL50oj/RI3HxZwtTOTjD2/rFteObFlgncWSsCGUcseCM3I6Q84AY4EpN00j0yy31Xd3YvBOh6dfpFYGBHF46OrnYgEhJ9o1gkWNRBzvUT0yHwJZiAGdWOovyr8tTOFgU2zp3L4wNT/fNvdtOXJn39cSVhiCZNxhrWQ3j/yxyYAO9LZFVuiMWWBRung7A2gSGy8TNqKTsvvu/aewjglmHd9IAKQrNLujBFYBfJPWyouKD2fCV3kpUq+hCYs2VkNcJojHLv4cDo0b4EBB2PttLFPCv4Ih/PdqGlDNk/Iyl/UOL8zpMajyOoUZ4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IXQ6FQMUw00oMqI2LWpdqGRX8XxWZHoeBSns/Vt98rE=;
 b=WTdMyfgTJ+6AETBZ1P+PJpw/xEKEweYt/CVmSwT/yW6tSqZNykSnIkMIBUyXLTCS7Ff0Uzkg53jcumoKmCM9pUegF5JGottAO42spnHW2UCEJJhCtLwSxCiaPY7pGZ2zx/n5Li+AyyIbcF97EoQ34OmEMEnwNAWtz0twMZqU0WE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by DS7PR12MB9501.namprd12.prod.outlook.com (2603:10b6:8:250::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 04:52:15 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Tue, 8 Dec 2026
 04:52:15 +0000
Content-Type: multipart/alternative;
 boundary="------------CDoHltdHIZXT4M0ifsA78xNJ"
Message-ID: <57822046-f08c-44a4-b801-29a99bddb339@amd.com>
Date: Mon, 7 Dec 2026 23:52:13 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] drm/amdkfd: Preserve GFX11 CU masks during profiling
To: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, Benjamin Welton <benjamin.welton@amd.com>,
 Perry Yuan <perry.yuan@amd.com>
References: <20261207091144.1953839-1-Jesse.Zhang@amd.com>
 <20261207091144.1953839-2-Jesse.Zhang@amd.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <20261207091144.1953839-2-Jesse.Zhang@amd.com>
X-ClientProxiedBy: YT4PR01CA0204.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ad::12) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|DS7PR12MB9501:EE_
X-MS-Office365-Filtering-Correlation-Id: 52290dcd-738c-44f8-1b83-08df54e7076c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|4143699003|8096899003;
X-Microsoft-Antispam-Message-Info: tRTgMQcf9Mk5iMhC4BJpxI1PsTkD7yl/NUgkzNPZHaeVhfyyfld61CFWtS6Xuc4Dj6MDeALmK3NcC/Svb+QZeaCBAo2bSNB1Em3SL2ZzaAL1xe9Jg/rPY5b6y89p4iuq72rA4EZ6kVFd3qR4oWQkOVXtFgrgYTyncyxsLuUaBxuwfwiqrV+xhAt6QkXKa59UmRf+3NV3fF+ZcByoKy+UMF3XXDDF0Nll0deh0z9o30+h73yYJ+/gssrmPcivAUOErxUKxLuJmyO2WB8JvNl+86SsFFz23Dpmf/sWdMGChld6WOHMLvh2enlWsnNAS5RznT5DbKQReI2WJn3WTdj9mtCcsBT076E+tMN24qQE8TIeYxj25G0spRSiZ/9O6IpflYxO0f4wPd6mRFsR9WGjFbqDos+v+j+1noRsBuNm9I7KbpOZ/8ibX/FUEoC0YxRrOTwBDyfaRag1Wf1Yig2SLQas8U9UEH06vvJn4xUIkCoILA+lgGUHUTiF/TCpk5urSQXnfWSPwLnLOM05oF1gcI+s8pi3SPJotUlM05x+ytvV7jCvhI+3SDBt65RXIQZawSN1LQc1ZB5VLbe8K18iHbBlO3mjM4s2B+JWygwSdpVSD/U8cAruDnm40A+gCPWKHQAQQ2gQeH1MTz2Ul5+XrS4nTomrDI8YzfqOAqaIdv8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WVJHazhWWjM3ZFFJcFFwbHZvUW1hZG5aSHJHbUcrMjAzWlQ2U0tPL0NMK3Bi?=
 =?utf-8?B?dzU0TXJkUDg4M2dYRTNtU25xNUZrbDMzZEU2ZDIxRlJjZGtKQ1pnTkhLV0VW?=
 =?utf-8?B?bDFNYlFXeUdDdGR1WWxBcUYreU9wWDdpQmw1VGtNYlFVSEpNM1hRWlArNFQw?=
 =?utf-8?B?dENCWGZxTGRaMm1PQjFURkRDZFJEMzBIdmwyNmN0YXl5VTNlbWg3NjFDSXB5?=
 =?utf-8?B?cXhQZ3JpSHJCQVVpdUVrSU1xbWZHazhBK1lPZmVYZzBLVUtEZFBUWFVjZmVY?=
 =?utf-8?B?a2w4MDdyVmFMVnFjYzJDZHE0WTNPei8yMllQVXNLV0w5U0h6ZWJHRnhiU00x?=
 =?utf-8?B?L3d2MnIwSDBZb3VkMThuak91bWZpMUVaNng3amJZc1BFbGRPYnFyZTk4MGgw?=
 =?utf-8?B?NXVTQTlwYzg5ZjlsSjhzUU9DQlBVbENMS2lEbVlnR09vRmFzZnViV1p4N0px?=
 =?utf-8?B?dms5aUlrSm92aEZvT1Q2ZFpuajRJWkU1c2RHR2oxT2NxWU15VE4xYVh2SUVm?=
 =?utf-8?B?S0hsQm85Zk5mR21TVG1kVnVycVFyVTA5TnZIeHM3NktaVmU0Vk1yVmsyTml2?=
 =?utf-8?B?czNxWEcxYmdHTzVIcmYzNGFQWDE0cW1KRmxnK0RDNnBJejNqdWdLOUUxamhH?=
 =?utf-8?B?STNuREZ4aGpwR1FwVmxxZ0V6aU42WEQ0TkxUcDFSM2xmZFlGWHhiU21KWXNS?=
 =?utf-8?B?aWo5aDRyRjJoQnpXQW90U21tNEpHLzcyb08rRnlDRjdaVzBzL2lzRWo3akRq?=
 =?utf-8?B?Z3VLZ3dURUl0ck9KSXJab1V3YUxrYjMyRmZPTUlkcjAwWmk4U1BMRktzdjE2?=
 =?utf-8?B?VU9RNkJXY0dhZldOQVZmKytmUEdJWWZkcmQ3bjRsVWlzbjg1THluYW9ESU9V?=
 =?utf-8?B?YUR0aHcyUHVmL256Q1k3VG9jZ1pnT0h2ZGxxZm5LQjRYYnpSSFBRZDhlVXEv?=
 =?utf-8?B?ZDdUV2UzVWdLNWlMNVliSzBudWV5Uk92WlhMMTBRdzAyaEpuUXZ6NWZqczA1?=
 =?utf-8?B?TjVpMnRReWpRQmtYQjNweG1tbmJDNDdCZE5xaU1MUTRxQ0ZFVjZ2QXlXN2VC?=
 =?utf-8?B?eGgwQXByK2FtTzJ0QUQ0N0NwaEEzckZTbFBVYVJIcHhrbXhHMWFJQ3M2dFpv?=
 =?utf-8?B?YUQwelVEQTlBRnlkMkQ3LzhpSDRvVCswVk9jRDAyRStMRFNndk9SU285c25X?=
 =?utf-8?B?OFU3MDhZTzN6YkNVWHVjTXBENDNGYm95Y0pPSkczOVVzaFFRYTJMdWhrRGwz?=
 =?utf-8?B?dFBLR01NR2QyTDRXOE1tYWExUmVDb0llR1IrMFE5Slo1dmpORC91OUh4WXl0?=
 =?utf-8?B?aWxCV2pna010Z01mUXhSZ2dUaWs3ZWdFbk94dkJnT3BlV21BalRqekluNDhi?=
 =?utf-8?B?d2FTQVlMR2tqMTV2b1Z0WVY4NC9SSmY5M3NNR044WjJDOGJBUEZEVnU2Q3VE?=
 =?utf-8?B?RWxtajhFZVhRWEM4YUx1NVNMRVN0NjlrREdvVFFpbm1tSFNKNG1ZODZpT2Va?=
 =?utf-8?B?NytwZGU5TFhwSGxUNlg5UHJsTmkySlhGendEUjJWUHp4dDd0cy83YUdhcFFr?=
 =?utf-8?B?QWJsKzlyOUdpaG90QWV6UUtoNzdiZjRIQ2FZNm42SENla0Q2ZWhNN0xIdHRV?=
 =?utf-8?B?aEJURTQxSTMxNTlMQkFOdlQxZkJlQkJoM0pNaWV0NnhQVWhWM2M0NVpBdjgw?=
 =?utf-8?B?alVoSXF3bHN0b1RxVGp5ZHN2R3pVWHc1YWVLdDBxa1J5Ykc4UEpYcWJaN0hN?=
 =?utf-8?B?QW5jMG9Gc09GTDBBUzZza3hoUnBlQjc4ZWxMVjdSOXU5MHlIajdldzM3UXBI?=
 =?utf-8?B?S2NZTWhYL2pNKyttOGg5eXRhRjhzVXdjaFJsQ214RFNyTTlXSTNnQUl2aytN?=
 =?utf-8?B?Wm1wZEp0MkI0eHBqektrbUdieWZ0OUY5YkFXU3ZFZUxqZERCTVcxVGhQamVU?=
 =?utf-8?B?Nk1XRzJuOUN2Uy9FOVpwZkk2VEhGb1U3SW9jUjRtN1hGL2dKWUE3bk5VckZF?=
 =?utf-8?B?T2FHOGZXcHNkRnVxdDZwNFJncGVLc0JpL0FOKzloWkVSWUdCcndFaFQvU1NV?=
 =?utf-8?B?TnVYWTgzeU5FaENRYVdzZ2pneDFQdU03cDBaaW02Q2FSVGhhQUtsOEJZbVBM?=
 =?utf-8?B?QnJCRnFLSWJ1YWtBR0RrUWlQZnVwbkZhaTAvK3Z0QTBhTUtrc1V3dWo5ejlK?=
 =?utf-8?B?OVJISWcrd0N3U0hJM0JYcU1DTFhYQjFHL1BqcWl3VktaN0xpWXljTmpYSjhY?=
 =?utf-8?B?SWVoeUN2RDFqMTJ0TkJOU3dWRDJyalBCL2kvYTJXSmFGQXB5Rlh5eXdvaTJ6?=
 =?utf-8?Q?khwNJ8fujuTPtKZufb?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52290dcd-738c-44f8-1b83-08df54e7076c
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:52:15.0289 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0w9UuvcGNb/0rjKiwv60pijPfPKIYzOqXFeJctg9cb6rUMAZ0vcdjyXeeHG7HRY1LEy3HNvBsHQWsAazVa626w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB9501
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

--------------CDoHltdHIZXT4M0ifsA78xNJ
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 2026-12-07 04:11, Jesse Zhang wrote:
> update_cu_mask() tests mqd_update_flag as a bitmask.
> Perfcount enable (5) and disable (6) overlap the debug-workaround values (1 and 2),
> so enabling counters writes 0xffff and confines the queue to SA0,
> while disabling them writes 0xffffffff and replaces the user's CU mask.
>
> set_perfcount() supplies no CU mask.
> Match the workaround values exactly and leave the existing mask unchanged.

I think the problem is that the flags were meant to be a bitmask, but 
the values 5 and 6 don't follow that convention. The  more appropriate 
fix would be to change the definition of mqd_update_flag:

enum mqd_update_flag {
         UPDATE_FLAG_DBG_WA_ENABLE = 1,
         UPDATE_FLAG_DBG_WA_DISABLE = 2,
         UPDATE_FLAG_IS_GWS = 4, /* quirk for gfx9 IP */
         UPDATE_FLAG_PERFCOUNT_ENABLE = 8,
         UPDATE_FLAG_PERFCOUNT_DISABLE = 16,
};

Or use BIT macros for it.

Regards,
   Felix


>
> Fixes: a789761de305 ("amd/amdkfd: Add kfd_ioctl_profiler to contain profiler kernel driver changes")
>
> Cc: Felix Kuehling<felix.kuehling@amd.com>
> Cc: Benjamin Welton<benjamin.welton@amd.com>
> Cc: Perry Yuan<perry.yuan@amd.com>
>
> Signed-off-by: Jesse Zhang<Jesse.Zhang@amd.com>
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
> index 62c3023152a5..9c9bd56f5bb9 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
> @@ -46,8 +46,8 @@ static void update_cu_mask(struct mqd_manager *mm, void *mqd,
>   {
>   	struct v11_compute_mqd *m;
>   	uint32_t se_mask[KFD_MAX_NUM_SE] = {0};
> -	bool has_wa_flag = minfo && (minfo->update_flag & (UPDATE_FLAG_DBG_WA_ENABLE |
> -			UPDATE_FLAG_DBG_WA_DISABLE));
> +	bool has_wa_flag = minfo && (minfo->update_flag == UPDATE_FLAG_DBG_WA_ENABLE ||
> +				     minfo->update_flag == UPDATE_FLAG_DBG_WA_DISABLE);
>   
>   	if (!minfo || !(has_wa_flag || minfo->cu_mask.ptr))
>   		return;
> @@ -56,7 +56,7 @@ static void update_cu_mask(struct mqd_manager *mm, void *mqd,
>   
>   	if (has_wa_flag) {
>   		uint32_t wa_mask =
> -			(minfo->update_flag & UPDATE_FLAG_DBG_WA_ENABLE) ? 0xffff : 0xffffffff;
> +			minfo->update_flag == UPDATE_FLAG_DBG_WA_ENABLE ? 0xffff : 0xffffffff;
>   
>   		m->compute_static_thread_mgmt_se0 = wa_mask;
>   		m->compute_static_thread_mgmt_se1 = wa_mask;
--------------CDoHltdHIZXT4M0ifsA78xNJ
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 2026-12-07 04:11, Jesse Zhang wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261207091144.1953839-2-Jesse.Zhang@amd.com">
      <pre wrap="" class="moz-quote-pre">update_cu_mask() tests mqd_update_flag as a bitmask.
Perfcount enable (5) and disable (6) overlap the debug-workaround values (1 and 2),
so enabling counters writes 0xffff and confines the queue to SA0,
while disabling them writes 0xffffffff and replaces the user's CU mask.

set_perfcount() supplies no CU mask.
Match the workaround values exactly and leave the existing mask unchanged.</pre>
    </blockquote>
    <p>I think the problem is that the flags were meant to be a bitmask,
      but the values 5 and 6 don't follow that convention. The&nbsp; more
      appropriate fix would be to change the definition of
      mqd_update_flag:</p>
    <pre>enum mqd_update_flag {
        UPDATE_FLAG_DBG_WA_ENABLE = 1,
        UPDATE_FLAG_DBG_WA_DISABLE = 2,
        UPDATE_FLAG_IS_GWS = 4, /* quirk for gfx9 IP */
        UPDATE_FLAG_PERFCOUNT_ENABLE = 8,
        UPDATE_FLAG_PERFCOUNT_DISABLE = 16,
};</pre>
    <p>Or use BIT macros for it.</p>
    <p>Regards,<br>
      &nbsp; Felix</p>
    <p><br>
    </p>
    <blockquote type="cite" cite="mid:20261207091144.1953839-2-Jesse.Zhang@amd.com">
      <pre wrap="" class="moz-quote-pre">

Fixes: a789761de305 (&quot;amd/amdkfd: Add kfd_ioctl_profiler to contain profiler kernel driver changes&quot;)

Cc: Felix Kuehling <a class="moz-txt-link-rfc2396E" href="mailto:felix.kuehling@amd.com">&lt;felix.kuehling@amd.com&gt;</a>
Cc: Benjamin Welton <a class="moz-txt-link-rfc2396E" href="mailto:benjamin.welton@amd.com">&lt;benjamin.welton@amd.com&gt;</a>
Cc: Perry Yuan <a class="moz-txt-link-rfc2396E" href="mailto:perry.yuan@amd.com">&lt;perry.yuan@amd.com&gt;</a>

Signed-off-by: Jesse Zhang <a class="moz-txt-link-rfc2396E" href="mailto:Jesse.Zhang@amd.com">&lt;Jesse.Zhang@amd.com&gt;</a>
---
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
index 62c3023152a5..9c9bd56f5bb9 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
@@ -46,8 +46,8 @@ static void update_cu_mask(struct mqd_manager *mm, void *mqd,
 {
 	struct v11_compute_mqd *m;
 	uint32_t se_mask[KFD_MAX_NUM_SE] = {0};
-	bool has_wa_flag = minfo &amp;&amp; (minfo-&gt;update_flag &amp; (UPDATE_FLAG_DBG_WA_ENABLE |
-			UPDATE_FLAG_DBG_WA_DISABLE));
+	bool has_wa_flag = minfo &amp;&amp; (minfo-&gt;update_flag == UPDATE_FLAG_DBG_WA_ENABLE ||
+				     minfo-&gt;update_flag == UPDATE_FLAG_DBG_WA_DISABLE);
 
 	if (!minfo || !(has_wa_flag || minfo-&gt;cu_mask.ptr))
 		return;
@@ -56,7 +56,7 @@ static void update_cu_mask(struct mqd_manager *mm, void *mqd,
 
 	if (has_wa_flag) {
 		uint32_t wa_mask =
-			(minfo-&gt;update_flag &amp; UPDATE_FLAG_DBG_WA_ENABLE) ? 0xffff : 0xffffffff;
+			minfo-&gt;update_flag == UPDATE_FLAG_DBG_WA_ENABLE ? 0xffff : 0xffffffff;
 
 		m-&gt;compute_static_thread_mgmt_se0 = wa_mask;
 		m-&gt;compute_static_thread_mgmt_se1 = wa_mask;
</pre>
    </blockquote>
  </body>
</html>

--------------CDoHltdHIZXT4M0ifsA78xNJ--
