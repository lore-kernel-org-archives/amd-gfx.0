Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB98606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 16:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cj6o0hfz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D93A112902;
	Thu,  3 Dec 2026 16:42:00 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011063.outbound.protection.outlook.com
 [40.93.194.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C2BF1129E1;
 Thu,  3 Dec 2026 16:41:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZfZ8jP/PfZNoNGdDo7rmon+Z1K7Layjoj7dhBcwgB/h3ObUhZIQ6PeAircLn6UtJJOFDQrCXt8VwXM5BO943TdXKR5B4jHUPe3TMBe03rnW89B59HY28HZg/F5ZvKJzk0eL/JYWGkk1SGuz4AQR3rEzM1J4losu7aJJtvD7rACQG5wclPXyJ01QNxDG/+Bp2yaDJ0xF6PZ9XLaubOoT+IWPDZKTfOWGPWs7FTyoRdMMlBtvFmfrfI1cWiFLGoCNLJzCIHuOTzTdhxs2+zGmIOQDd3pQo8qmpLi6Wilc5Jy+y60KrZqgUHeQdEnKhG8DmoMXW4ZwkDXLXcm0nSO0qgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wjo6qJ4jjIgclvUWJoQzERSDhl2J7DtUWb5r3Vgj5AU=;
 b=Kc2E1gvvpQ5IrPdug0E00b5qXNi+3qK32hU6lwr2rB8san0GXZHDVzBJdco4do8XwNLbc8UCZJJ9ABkBVYIhbkHOwKGbFA1DTBN2Sh8ZWrVO7MiUFNM1vqtx4w4StznljF4VkvnIi+T0sb7LCIYvwcrWi68+W8ZbchdVhpV73Wcl/9sbETUeMq3AKLxe5DkAvmXhrithy9hSXtcZDLUvo80pQrJQt2NvSkArVIYElVfDfc7yP6jlwCXWSF/Mw+5/MtF1ns5X0lbqzytQBBfBZl4KtqgqwiiFcOZW1CnkTOwnVKU7mJKXR/R26K1XNvrUThuIote4XuZNl+/jQnxoSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wjo6qJ4jjIgclvUWJoQzERSDhl2J7DtUWb5r3Vgj5AU=;
 b=cj6o0hfzFN4EvAY5ru6etI5ae1MFlzEeca6OsZpXttL+kS6MENbKUd2ahOSKm+g9nsrKoS5SZ+gtWMSp6VrkgkqB6EykPcViI2MDG5K45l8s2cRVdU3zSqb0uJr9tFaOSI2bM+i0/1oeCtoMTem4Db5u+/AukUL3lETb9Y/x4EY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by IA0PR12MB8896.namprd12.prod.outlook.com (2603:10b6:208:493::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 16:41:49 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Thu, 3 Dec 2026
 16:41:48 +0000
Message-ID: <3524b782-f992-439a-91b7-a95429c6c0fa@amd.com>
Date: Thu, 3 Dec 2026 11:41:45 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: simplify kfd_debugfs_hang_hws_write()
To: Dmitry Antipov <dmantipov@yandex.ru>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261120095839.745461-1-dmantipov@yandex.ru>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <20261120095839.745461-1-dmantipov@yandex.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YQBP288CA0021.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:6a::8) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|IA0PR12MB8896:EE_
X-MS-Office365-Filtering-Correlation-Id: 376fc9b2-fbf3-4f2e-8594-08df515c5301
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|261009223027099003|10067099003|11063799006|56012099006|261021123027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: OOgSikGsRM1TQlb0txRIseDQNSW0Ngklu24uksLz2qWPYk8OvkrozOzJAXZytfVmHr7A3RRaGQWFgLbxQYB9k5oZI0Cad7pvDMV7y2KtmS9DmlC5ZLj+efcXy5aFdCG1ebKxg5EDowv60CGT2n+dTPv8t0AHf84Pzv9ZKh9SoBWoOMBgi+57FP1DKycKZfMyygBI3aQyvV5/xjKQgJDjAJK3P6JWExudRy0ehyOqTtv//igZ628Dd0JK5y9m4iA3RJYF7cmWin6cbfsWOjPA1BEUfNbmLQwUpsS6EhLZnZ4TIprmNzFKyL4gQcERRb/d9rGu2Im9bWkvvOP0QvdzS0h+CLR6DPAy1m7H5OfRHpKXSYRk/IwvYNXW1le6W6VO6mAp91l3ihX9+MkLaftpPRsG5dLmHDTwqjzF92bkw1YtZZi0MT4/SE6GZI2jCj7whFWdbveQjWAGR69UqdNYf2UMBS0bnTlX1uqkbggmUCIlIQ0vDTI3DN006xF6bxl8iGmlEHdQ6eDd3CDi/kPoM7R7R6xQdyhTiQw4vY6kJ3dKGEAZVNSQSN3yEE/p2ON5Xy2xPV5+nQfYHz3hglhHj+GU7+gxvWi1fXFLR7676hWODfTHwDZ72BdSMob9RqRxIoZwAtU+He/u46kQYUjdM11cnc1qX1rNrYvDVUOgIxM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(261009223027099003)(10067099003)(11063799006)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U2F3VUs3NXB6ZWsxL1I4b3VXckpPQTQ2VlV2Q0tzcHBOdjhKeE4xcytsTTl2?=
 =?utf-8?B?cER1ZUM1Rkk4MHlwcG9sbWFjUmRZOG9aamQwUHNwTkhEWk0wR243VlpTSzhN?=
 =?utf-8?B?MDNLYjRXTElISkNSdnh0UlZQdXB3cWFoQWpxSUp2d1R4TEc2QW8wWDlXUWd3?=
 =?utf-8?B?a3hXYm42UUJjbjJsVTl3UG5TVzl5MTlOMzRrRDhUUGVQaDc2bmkyVS9Ib3Fx?=
 =?utf-8?B?ZnI5OWM1c2t6RHlkdEZtK1U1OHNoZWFrc2U1bWhlWmJsZXFuY0hsVzdjZDky?=
 =?utf-8?B?U2FCeldKd3JHVTlsS1V4aDJ1Mm9RUCsxbnNZVHd5a0hQQ1cxMXhpak1yZWZH?=
 =?utf-8?B?Y2dBNzl6YlI2QVdCN0EwV2hJU2s2SDVuU3BGTCtGNnN4bWxHdE1ZMXVlRzZh?=
 =?utf-8?B?ZU5Ma3FHbHcwTXA0Uk9LbXBDSE9Jb2VRWTk5MW5qWENGMDFtYXBGRDR1eHFT?=
 =?utf-8?B?N0M0VGVGN0lUUWRHRzI5WjQ5bG5Rd0FPSlJRSUFSM1ZSamo0ZnI4TVNzbnJW?=
 =?utf-8?B?KzZEbnNKTUxqTHVUOS83UlFmWjB6bnZ0L0hGcVdHRTJ6VEwyTlVrcFdyc04w?=
 =?utf-8?B?Uy9Td2lWMkwreSt2UG00NVZya0ZiQk1QL045bWkxTzE3Y2xMTi84TTRzK2VT?=
 =?utf-8?B?WkhMbWV1eVoxM04zNlB0V2JkQTAvbDFiQjNNQkkxN0JMOEZvaVhMTG5kYlRT?=
 =?utf-8?B?ZGJvQ3BwcW9udFc4ei9mbWN0VWxueGhabnpyWUZhbTBuUllMZlNoVkNkeG9G?=
 =?utf-8?B?UXJmWGc0dXdKeFo1eDRJVG45TWsxWlZwaGF0Q0dhc3UrSi9DZ1JYMG1ocmJS?=
 =?utf-8?B?aGhnSXNNRDhjOE9NcDBBelJsUWdpSzBubXBFWkhMa2MxbVJJb2tvenRhY2Vw?=
 =?utf-8?B?WGVRZlZNdmtvZGhRR2UrY2pScU1DWG9PckJ5blM3T3RkaWZhWnZmSUVxOENR?=
 =?utf-8?B?QjF2TUdGbEFRMU9nSzF4NERtRXR5N3NGL0w5Z1ZGZ3VINUduZGtCSXNJK2R3?=
 =?utf-8?B?V1lzTE1sM3VIMDNEMDZIak5EajI2OUNsQldUWDdZdTJjWFgrbGgzNExza2FU?=
 =?utf-8?B?TE1QNEtrZ3pVbG1OWU10bWh3dXZzZHgxUHpyNlJjV3pWRDZLd2pldkRjTFlE?=
 =?utf-8?B?b2Nmb09sSThSVVRadFVKTldaKzMxQ09NWTlQcG83VkcwS2hubUZRcXQ1YnFh?=
 =?utf-8?B?ZTVscFlsRWt6cWgydjZxQjNFbkg3N2FaT1Bwd2IxTi9WbTB5bXBVWUFiczNH?=
 =?utf-8?B?QlR4bFc2SVUwWDZNV254ZmprdnREbzE1dVQrK21FWVZJV244Tzgrdm1OYjJK?=
 =?utf-8?B?aE96a0xEcTF6dnZad2M0K2RSMUhKcFpGTzIrenExdHNjZXhNS3pKaEpvWEJn?=
 =?utf-8?B?enZqRDlTT3RVbUlvZkMxQ2VxSkJlNmZ0VTNZSERXK2ZsYll4SjUyUTA3cEM0?=
 =?utf-8?B?aTRsTFM3RjBtdmtvVEV2WUZUOFBJNzAxQ3Z0RTVIRW44eEh1Q2pkZm1PVGhq?=
 =?utf-8?B?VjE0QnZOSlNjcVBVY0NDcHFLTEpEa1d0VEFsVnovU0tBUXRzTEpHSjdSbzY3?=
 =?utf-8?B?MHlhQVBUQ1pnaExqQ2RZT2NwdVBHbFI0WXk4VGp6enQ5M1RZUElqZDJOTTVi?=
 =?utf-8?B?allVWG84UU90QnpXNi8zSE04SDJtL21jazMxWW5DdGhkUm5RUlJLUy9sYnlw?=
 =?utf-8?B?NGlkZ3pZclF6RXhxUERRM0VyODNJUXZQVVAva2t5MEx4VFU1Y2Y0K2xsYU9w?=
 =?utf-8?B?b1pNcGdGOStlYzloc1J6WDdkd0FIWksvcHduUnJKTG1FNFBMaW4vVk5XZVAv?=
 =?utf-8?B?aVQ0bVdicTNKTUczZGRyVWt1ejZCMjd1c2w3emJNa2tMc0hLbUZiYnAvN0Zh?=
 =?utf-8?B?eVByY05kOUMxODRrVUZUU0YxZHRMUjNYUzRJb2pHeTJORC9YSXozM3YwMVhN?=
 =?utf-8?B?cC9VeTFRT3RnblFRVTFHVkh5NEJHQ0Y4L01pNSswQU5TTUpQU0ttU3lNVXAv?=
 =?utf-8?B?czBsMUZ0RExnaHNtNnk1a28wZ0V6RnNaUkVZRW5BNXFXWWZXTTZjUjdqWGJH?=
 =?utf-8?B?dkIyVGtaaHY1NlNjYU1KU2I0MlZVc0VucWZJWEdWWkk0alZJd1p5M1lBb3h0?=
 =?utf-8?B?VWxxQUhvT0xObnYwSUF4elVNSXF4Kzk5UkVKZG1NOE94NUtaOFBGMEdHVTZa?=
 =?utf-8?B?cDA4UWtPK0Uyb09ub0pXZnh3MjZiSVpoQWl1bnNYZVA1c0ZVTFNzYnE1WTVO?=
 =?utf-8?B?eDRLaDhkSkJFb2QxZ3VTRDNoaXNoOHBRMlFmQ2RyQnhXUHRNYk5kSnNKZGNh?=
 =?utf-8?B?T0NrdDNoeU4xNzFkUzRnVUdFckFUQ29WVHYyWTIzM1YrM3E4V2QxZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 376fc9b2-fbf3-4f2e-8594-08df515c5301
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:41:48.3594 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RtiDkJKozykXzXEUYuCpXh323IbeTfBeQWQaLyZUfqJraAlrIDNINXKlimx6OjN963rXJpMEbZY2e8ysR4bS6g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8896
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

On 2026-11-20 04:58, Dmitry Antipov wrote:
> Use kstrtoint_from_user() to simplify kfd_debugfs_hang_hws_write().
>
> Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>

Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>

I applied the patch to amd-staging-drm-next.

Thanks,
   Felix


> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_debugfs.c | 25 ++++++++----------------
>   1 file changed, 8 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_debugfs.c b/drivers/gpu/drm/amd/amdkfd/kfd_debugfs.c
> index 33e905d59dd9..251d9ba5af98 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_debugfs.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_debugfs.c
> @@ -55,31 +55,22 @@ static ssize_t kfd_debugfs_hang_hws_write(struct file *file,
>   	const char __user *user_buf, size_t size, loff_t *ppos)
>   {
>   	struct kfd_node *dev;
> -	char tmp[16];
>   	uint32_t gpu_id;
> -	int ret = -EINVAL;
> +	int ret;
> +
> +	ret = kstrtoint_from_user(user_buf, size, 10, &gpu_id);
> +	if (ret)
> +		return ret;
>   
> -	memset(tmp, 0, 16);
> -	if (size >= 16) {
> -		pr_err("Invalid input for gpu id.\n");
> -		goto out;
> -	}
> -	if (copy_from_user(tmp, user_buf, size)) {
> -		ret = -EFAULT;
> -		goto out;
> -	}
> -	if (kstrtoint(tmp, 10, &gpu_id)) {
> -		pr_err("Invalid input for gpu id.\n");
> -		goto out;
> -	}
>   	dev = kfd_device_by_id(gpu_id);
>   	if (dev) {
>   		kfd_debugfs_hang_hws(dev);
>   		ret = size;
> -	} else
> +	} else {
>   		pr_err("Cannot find device %d.\n", gpu_id);
> +		ret = -ENODEV;
> +	}
>   
> -out:
>   	return ret;
>   }
>   
