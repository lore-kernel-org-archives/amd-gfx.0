Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287E5606A326
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 02:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MLG4x5ez
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE13710E0E9;
	Mon,  7 Dec 2026 02:38:41 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012024.outbound.protection.outlook.com
 [40.107.200.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A17A10E0E9
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 02:38:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A62SLBbjuP3NPlHnU5n2ZVGR6lU2uS06f0o7uEPC7qqnvLy82u+2BCtn9svARsNZoxpRxmzinkqPs7My0FmohqMpNORKpAPfr5RNWNlleKOvI0+jpiUrEgJH80wvVwt6GUD1tSJpDxxxGUI1iJla8S03jEiNPwHv9cglhhYErlS+dfyG6RXB1indrd+s4gai35gResSj8LQsc1tHvVluaSjsyxGB+z9aohaYYp+bqoOo59+iwfXMPcY/HKB36ZQcRLjCpmPLfS0GSDxRxeNhUPv4Dot0Umcee5xKKTQf1Eeh6Xb67kuOdJnZZloxYt+cTyeghfW+QfnAeBvtCDi2xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ogZBU/Gfqa48dKyU1BrcV4XLRK79OC6lxRyQl/Ogn5c=;
 b=oX7Sk+IMxaQMILNZ2YpOjazTaCohOq27XsPAA8KLXlNhcXUCJx4wUYaVLm1+OjsrSR+QwQR9m5+5WGPEaUfttlcQcN05xjwNg/ETUEcYM6cS6EY8Y4J2MUd2koaUYulqlhicbnz3JfRz8GvOUvukgRgb276R1aGtEr8rLj6uHW9v6gNRHTmAOXNcc3+q3wm3oPqcx8ij4pH8rPr/vXjMlxAfJb/fN38FmD4XRhwd7E+M8AyH8hem7JsRZ200Jxc84Gr713XzOm65W/ELU2TEKyBB5G3pyajuIv+zMWE0+Iu9Dm3VixJ6+cqr55QzZQPjZ16IzC11FA2TuwzVA5eAEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ogZBU/Gfqa48dKyU1BrcV4XLRK79OC6lxRyQl/Ogn5c=;
 b=MLG4x5ezkq0hu9v1eIwfJM/fht8wQm3VHR3kT/PBO+S7V86ObemNsudoZdFIzfZczj4zi0teaNMh1fexvBi0F9Zcaaj8O1a27Ei37MWBOy/gPCAAYRhYtKX/SYO19qaLypX09KvoGurNzouvJ0b32Azh0744PC+pulXJd2a/xL8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by PH5PR12MB207799.namprd12.prod.outlook.com (2603:10b6:510:501::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 02:38:31 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 02:38:31 +0000
Message-ID: <0e2ab0bb-a362-4f3b-891c-5d27124f7da7@amd.com>
Date: Mon, 7 Dec 2026 08:08:25 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: increase AI mailbox message poll timeout
To: shichao.jiang@amd.com, amd-gfx@lists.freedesktop.org
References: <20261126203548.10279-1-shichao.jiang@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <20261126203548.10279-1-shichao.jiang@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0193.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1aa::7) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|PH5PR12MB207799:EE_
X-MS-Office365-Filtering-Correlation-Id: 5cf43745-12d7-4f7a-9663-08df540b2e71
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: dcrd/eFyD5doAPh/D3Rt6mYWinotoypVtuhfSWezJ4s9URexFBCF3uXtEWER+RKuoQV0xdCTR4i20ifR8NIJcsy7jb790Gk8sF5cYjue4YRAInId9zHlYXgHBLNjFsWBEF0rKFwjy8wWP2EIxEttH2cYjN6yrrguSmx39Jt+bqk2uw396QmIz12Eg5rcjc2H9rCQ44KmiX4YEUco2wn9lxGn5GRcQ5G4fr7UXzkTRYRHBirx6IHE/O+c/Vm0NG9fHKdRuy5NyDv9o66n0vA7dLP5IF7ZHxW4NV/ZS9paWoVO6hohePCEXGUDKiOXMoHGGiU6x3r0jFarqcE0cinSGH8XuFtKSe+uHwC0+sjVlGijkOsIxV1/ff3GAhV+dLcUXX+npiY3FEuWqLz7JnT4j3ueNP/6RAGOvvYUV3BPXgHRHD8NPAP0leUOQBnd4yZz6/qS2YBJxIAtvCORPkvP14lxcbTDL+B2N3m2+LyNEkxDA46j4T03X9uxnIohs48o5lVx0F7Z2fn0kv4kRWJzqO16Ax9xc8+NY3YorCPuLqjd7WVtDW6n3IbHRIaJdZbRXgIeEbk2cWvY0IwlzGigN4WQ1MX3KoRFoHiuRyJ7A+lszfnSAI9X7ZNf3DhmHfKpuZGD/6tYNhW8SyC6i0Fss15Q3zMMd9qQ+Ekn4SlZZeg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RVA5Vmlwa2gzWVc4bzc1eGdZemtZQWsxbEE0L2daYnVpMGN6YkRsdGpMWDgr?=
 =?utf-8?B?M0x4YkF6UytoS2YzWTNielkreXlrRkZTWVdnTFliakh5cnRIc2YzcTZYSDZ2?=
 =?utf-8?B?aHplMHYvdTU0d28rNUZGSUh0SXhFWHRacWFUVzFQWDlkcFdld1g5ck9STS94?=
 =?utf-8?B?QXd5aGI3bUpFeVNqbnRGVWcwcXJtdnVEWS9aVmVnRTBzNTdSR1hyTDQ2VTE5?=
 =?utf-8?B?UWQ0UWJ5aHRjSnNlZEdyNnlCeWRndU02RnZpTjRXOHMyRlUwbGw0MzF6UlE4?=
 =?utf-8?B?MjQvcDRNcTl5RkpMTW4vd1ZZQzRzbGp3YU8zeHdlajRHZVdIR1dsQXgxMXIz?=
 =?utf-8?B?QUoxSTlZSVpGbmI0ZVEvOUNZaTRNajd6VHF5OUNiaUUrd1VpcGJBM1k2UU9q?=
 =?utf-8?B?MUJEeWo5eU5UV043R2hZSFZ0blF1M1F0VndJQjVKSFFWSXhUdm82eVlrZTZK?=
 =?utf-8?B?WXFyL1JnbXpZN0MzSmNIN2FMZUtGeTRzSVdXM01VL2pNazU3VTRjaHpaOXA0?=
 =?utf-8?B?aytSUXF1WGVwcUFDU2dPTzlSTytjMnM0NjlqWmlmRHlGaS9RbzhrU1dIZjV5?=
 =?utf-8?B?WVRjWUdvSGk3UWJqb0psWmpFbExiK2V1YkpFVjB5OVJ6QlNua2R3QVBnWmxp?=
 =?utf-8?B?cXh0MGlEb0ZXRm42TSt3cHpHcmxhMEFWTDJHVmJxdzdKdVh4a2oyTGFGYmxs?=
 =?utf-8?B?TzAzTGhCVDNaRzhITHNRRTdLSzBmWjRHNCtQZnhWelZCdEJ2RGRrd3ZSaENU?=
 =?utf-8?B?M1VJWU5pSms3N21LWjJ6YXJTWXVBZklBbzJHTElGZWg4K2p0NkJxZ25kV2k5?=
 =?utf-8?B?ODJzcTZteW9Tanh3K0t2WHRiUzFrK3h5L1hIZVEyVnFRL3dTbEgweXBXU3F0?=
 =?utf-8?B?ZTZOSnNiZXlJOGc3aWZGUElvTXdSdWVBNGorOU1DL0lIVjdhczdqbDNqdHlv?=
 =?utf-8?B?dlc1NHp5UTdNbXJMSTRNUC9HMkMycGJrb3IwOVpaWUlCVjVTd1FpMlJGdW5V?=
 =?utf-8?B?K0VwYXpnRjVoSG5QNXFNaE9zSGRCR0VPWWQxYTh4bnloTE42dkk3SkV4amJR?=
 =?utf-8?B?NDllWlNrcG1PS0hOSnNXNDJwUnhvaTdtSFBFZW5ybUJJRUNsMnpFdFJlWGVJ?=
 =?utf-8?B?cGpGOTRiYUlmeVFJOEIzcDNDOWoxbmFFbUh5cWR6QUtiSnMrWG5wSjR5MUs0?=
 =?utf-8?B?RG5QWGJ4NWh3YlgzbldaNDM0MG5relVyc1lEMURwT0xzQVUwVjhzOVNoZmZB?=
 =?utf-8?B?VGNGL2t5aGFOK0t0dUE0MXk3YmxBQkxCK0NtVUNudGdDdCt0TCtrdGloOWZL?=
 =?utf-8?B?NDkrOGNpMWxnVW5TWUlHemR6RnhyZnNLenVLSWY4eHk2SXBSaVBCK1ppemRX?=
 =?utf-8?B?ai9TOWZNMS9iV2IySmk3aDhWWHJuNld4c05nYnl3d0VNR0FDV0xuaUp5YnpU?=
 =?utf-8?B?NUUwaTBUMUEyQlNnc3NWOFNvM3NjUk84RmdVd282SE9sY1lwTjA2UHhmdFZz?=
 =?utf-8?B?ak0xNXFYSWxhdWR0aEU2TnE4S1U0bzN5QTc1ZEtjNFFQWlIvblZuSm5OWW9Y?=
 =?utf-8?B?ZDVGek4vd25keGtTRDlhUlpGVERVazZGOWxZN1h0bzhuaHd2VHhlK3R6c0hP?=
 =?utf-8?B?eGZxYXVLSzdXUTBiOUJDbXlqTXRhNkp4eWZoRzFvTjNsTElzZElMUVJrelF4?=
 =?utf-8?B?TVQvVUZJMjQrVWt4b3ZvbjREMWF4TjVkVW1TVmJQbk5nUVN5UmV6eDFObzBM?=
 =?utf-8?B?WHBtMFB6UjhISXBHR0d3d0Uzc3RRQm1XNldVU2hCRHloeFdMVHUyZWhBWWxk?=
 =?utf-8?B?M0JsazViUWFGejhGTmdRWk9nN2NQV2M4SWozVVlWMGxDaCtyNGREc05tZGF6?=
 =?utf-8?B?MWx0T1NSam54QjZHTTFQeTJLQ09MSUhDTEtqZ3l6YkRvTDdKK2VMUWgzWnZn?=
 =?utf-8?B?dVRPc3M0YVdyL0pSYURLYzMxeU95VDRpVTUyYjh1VDMrV2hUcldyS3dEbWEw?=
 =?utf-8?B?NXl5eXFjSEMxMkllS3Y5am13ZjVTOFpHa2VDZGhmNm9SVjdyTTJUUEVBMVEx?=
 =?utf-8?B?ZkRaYThpaTBXZHRvcC9EbXp0SFphc3BpendBbjR5YXNHc1J2U3BxK3V5aUNZ?=
 =?utf-8?B?eDVzVnArdk8xSHNieWtEUXI4b2daSWtmVmVHdjRKM2xFMTNqN2lvU29jaDBt?=
 =?utf-8?B?ZWZGc2F5dGtlZ3IyZ3FZMkZDOEltSWlDaWwrdnh3cHlqcjhxZERBZi9DcVdj?=
 =?utf-8?B?K1kvbG42T3hYUFlLUFRaUmMvTzI2cWwxb1dYOXlZa1hwQUllVUxRV012cmkz?=
 =?utf-8?Q?BMAfX+f07eE5b1qIDs?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cf43745-12d7-4f7a-9663-08df540b2e71
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 02:38:31.4131 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IrX71UF4iol31UBUqgopY2iA5awAg7pDwbAQbKBrFcYwjuBH+8ibrUwTeXqxyXo9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH5PR12MB207799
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 27-Nov-26 2:05 AM, shichao.jiang@amd.com wrote:
> From: Shichao Jiang <Shichao.Jiang@amd.com>
> 
> The AI_MAILBOX_POLL_MSG_TIMEDOUT of 6000ms is no longer sufficient, with a WGR taking just slightly too long on MI200. Increase to 7000ms.
> 
> Signed-off-by: Shichao Jiang <Shichao.Jiang@amd.com>

Acked-by: Lijo Lazar <lijo.lazar@amd.com>

Thanks,
Lijo

> ---
>   drivers/gpu/drm/amd/amdgpu/mxgpu_ai.h | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.h b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.h
> index 874b9f8f9804..9c03e4915ded 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.h
> +++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.h
> @@ -25,7 +25,7 @@
>   #define __MXGPU_AI_H__
>   
>   #define AI_MAILBOX_POLL_ACK_TIMEDOUT	500
> -#define AI_MAILBOX_POLL_MSG_TIMEDOUT	6000
> +#define AI_MAILBOX_POLL_MSG_TIMEDOUT	7000
>   #define AI_MAILBOX_POLL_FLR_TIMEDOUT	10000
>   #define AI_MAILBOX_POLL_MSG_REP_MAX	11
>   

