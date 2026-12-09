Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CF6606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 14:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fBA1A8j9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C38010E6F5;
	Wed,  9 Dec 2026 14:01:00 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010063.outbound.protection.outlook.com [52.101.61.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F2E810E6F5
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 14:00:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Whhl/RkcmuiaZ2wAdqVaVPHXk1i1mFMu76WC/K8qrt+3QzvxNsdkHtPvIUr25KIr9m/DN6RIcv43M0ABA0c2FfLuD6I8SUAt/8crLMfFi+JBkGm2vJ5SjI+HuYgumFN9EqYGP9y6rZL7Ppzavq7Y6IYOlvisgkTjIcnE/8jDHVql+N9lvw1jYDrKxY057/U19lg5Vx09/+JY9rayCLLbTb4AXVOklsA7kC28bGWZOf42IBQmU452YxU6yCRUr6JgocGniOcTr3h4YFYx416J+ZMN+P8X/Zkb1p/5QWAxECal20/A+TWolv2APo0j9cHSbrWB/ohRrPqzjy4T9md36A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wF9oCFT59mDPQQLbOCGyrYmiUePZc1XAMt4hxquILZU=;
 b=zRMzBly6Vidjjbzq+lxc4Tc7NJagYk1ZTUqxFJq06ld4f1aZuUyYK8uszNoUb7doCroSGa67B+C6PZxC8280eWyrpSEXiuN+DylxbpcQtXm0kve3NTkSRxTM/soa3F9A9KgLa0FvqFKx3ag4NenwXQ9kt24H1fF+dJea4oBO0ovdltA6Er4CHnDZgKKG7Jl0mJjlDk1NMCZ0bD6JSGw77K78eoP1UEH2hci5jNSChNY1yrp6qWLTXB0hY/xY/5xtRhEILjExHYcxNHxJTEs+a1ZikJAVvIsSVcU46HaKIxsUxhXtWHE1DWpsPTrU7mWb00i+L9pEotissXABVjniug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wF9oCFT59mDPQQLbOCGyrYmiUePZc1XAMt4hxquILZU=;
 b=fBA1A8j9y7y1CHgdMGdvIQfoNi+t8n/TOmSDj0lonnHSkZ47bTWuE7jhCyVwiqMTwcf0Zyfa23m5iu9KBUO0lexRNj/Imgwob2hZEBH1qy+YXbaUSI8Bk7xfZFDIdItTEH2eznydBx610VtVcGxLntGPC1ELsM0Bqa8e+uSf6Tc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 IA1PR12MB8222.namprd12.prod.outlook.com (2603:10b6:208:3f2::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:00:47 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 14:00:46 +0000
Message-ID: <12ef1706-b43f-4c93-b7d2-9e3978c18e18@amd.com>
Date: Wed, 9 Dec 2026 08:00:42 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: add an apu sysfs file
Content-Language: en-US
To: "Lazar, Lijo" <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
References: <20261208-amd-staging-drm-next-v1-1-c69f7abdb413@amd.com>
 <09ec55d7-4cde-4e8c-a01d-09dbd3b77e58@amd.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <09ec55d7-4cde-4e8c-a01d-09dbd3b77e58@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH0PR08CA0001.namprd08.prod.outlook.com
 (2603:10b6:610:33::6) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|IA1PR12MB8222:EE_
X-MS-Office365-Filtering-Correlation-Id: b7f2032a-01ff-4460-35e7-08df55fcd232
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: C0MYVrdjnxEZGP7GmQYswKQzVoN5PCtfAdF3FSTYdx/ubd6ZszdfqVBEY6e/m+1R/8lHqxEDcvCKTE1IER6YXC7m60y/as89bVYkFBicyR+FcddzUupCOGKpGjqA3vniomKZbdOas1o0MJlgw0yfiHzhA9W1lFuO1CUZNL7C5cmum9IqgM9Snxgox1b4ZDMGxLw0VInIviPY4Ql2CIS32Y3RYp9lS1Jj3jpvTBWFk/K9hhTHKWzKVp0jHQr38OBS62r6ISFPzIt0sUoaajEpGRLw9zfaLKelXXwkKHRUMisPZvpd/fF9WsPXsWhvQlf1Rsx/MZ6EPYFQRA9nfbc8SDfGDUJCWVPZ/YlbcUivmQUkyv9mSvvX6FiEyxeukQ9OGESBO0A6pop65mmXU//jkerVG8/KBAeh7uXEEf57qEPf6FhnbgAoKHHXE+mgtMdZvjTypc4daLxm0lU9aWyDBJZwRUDFomtixx2OB1xMaiI/b+GHOVURzLGWH2xEdwUL/gDri2f7xz33CAPBqpaZ7eCrJpcpipb8EYtja5aOongG6yl7yOEloCtwFddyl05BIbIyhr+GqNrsWcZG+q9/trRecoLXAeDd6TZx51qWGZPBOV1TQ541GEwEpgJs1PEx
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5867.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bFlZSUY4K1lMMStpdUU3N3JMZndnRlJvaVpScmprYTZhTG1aUmlnRmNLOXpp?=
 =?utf-8?B?dmxWRi94RHdFZUZLSGYrZUN0dWZKYUJPOUNxUitaSzNWZGU0SVdCTi9KUDdO?=
 =?utf-8?B?WXMvZllhQVVDNE5XTy9hY1p4aEVtZ0xiTFVPMmxzTHUzZldiUmpGcDlzTmZl?=
 =?utf-8?B?TlNhZVJuSExjNSsvLzhRbXl0aStlSkQzZlYwVnNQc01JaXVPR2IwZ091cU1T?=
 =?utf-8?B?ZjFtVzZ1VTl4ZFFKZGhGWVVuRGxGd0VpNkZjYXZBSm9Qa3VGVC9JOEJtaTEx?=
 =?utf-8?B?WDhmNk41dzBZRlpFWU4rS2laU0pVVVMreFFmTENDU3RkN0hkV1VlZ2I0blQx?=
 =?utf-8?B?TmZWTEdVcU5Bc3F3WEJaU3VKRHhNd1c4TExxK2hCZnB2aTVXRVJ4RFcrdGFX?=
 =?utf-8?B?ZnBJaGRoN1B6dkljZUZxVENHbHlkMEV1R0xJK1I4Qzhnd3krZlU4L0xFMkNB?=
 =?utf-8?B?a2VwRVNYZ1RialFJQTZsNzlsMmtFdzBhQWFZYUdyK0swQTV4TjdBWXY2Ujhh?=
 =?utf-8?B?MjB3WUF0Y2w0K3BYRElLaDVDM2JTZ1pTUTJ6QkFIRmVHMnQ5TjVQTys4Ynl0?=
 =?utf-8?B?TkgrQXNweWxFQllpakVDSDRwR2ppaW5nSXA3b1N5TnR0cWZrMkprUk41dmFX?=
 =?utf-8?B?MXVMenRpY3RwQzNnQ09LK1cxZFA4NE9nakUvdFNub3MyUVozMDFkOGxJbmw2?=
 =?utf-8?B?dzNmWG1vdWRaUHBCblUzaWhSWnVyWFVMN3FnazVFWnlUVmQzS2tHZTlaWUdS?=
 =?utf-8?B?NXVubXNKYzhwb1BXeUlscWd5eWNOMTZrTTdlTmhJdXE1YUNtRXBnc0Rja0NG?=
 =?utf-8?B?MENDRjNqUmdhVi82Z21JLzBxbFJVb3BrOTBteUVpQWVrTnEwWHNRWVNNaElL?=
 =?utf-8?B?OUlhbU80Q2s5OURhQUtObXFMZFFnUXJ1RFpnY01hTFVQQUEwTXB4bFVLMGFa?=
 =?utf-8?B?eUhXSmlZbnFURTk2eUFxRmJVK2k3Z2prL2V5V1pyTFhlL1JGNjZwckc5alJw?=
 =?utf-8?B?VFJwRHJiQVZqUzJWMmJwOGhiNFlHU1VwOHVoa1hvRWNFRjFpcEs0c0tpNzBt?=
 =?utf-8?B?c2FrVXpUaVcxclhjZlRuYVFtOElkdHZPck1KdXJVbkpUS0ROckF6aGFWdG9j?=
 =?utf-8?B?VVk2UWFjb3NveWZLdytLYXJzbTMrUkN5bS9GMFVMSGVTWkpiWHZWK3pjdTNN?=
 =?utf-8?B?bzR6V2NTOWk2cU5va0pYR3BGUS92d0YwcXI0Y1h1SEh6TStQeEg2OUNvT0tq?=
 =?utf-8?B?Tm9hWU1YSjBSaTk5R0lDNURGOXE1Y0UyNHh5RlkvOFpRVlpJdkg2OHpBTElV?=
 =?utf-8?B?UVlQc3JuK2FGYkQ2d3ZPZzJLbmpwa2JNWEl3VC9BUzBERnZVbWxhWStpbmlM?=
 =?utf-8?B?UmI4U2E4NFBnWjErOENqcjNWMWZ6MXNoeU5zRmpmNUhyMVhPWjNxZUR6WnZ0?=
 =?utf-8?B?OER5Y0RvNFJacExNUUhRejQzS2JyWlVqSjQ1cUJCWUExckNWOUhtTFE4T3pD?=
 =?utf-8?B?ZmRiVFE5T1FsYktnNTh4bmJKenZWNmNwMW1heWpXVlBRMDdHV1JLOCtpNlZn?=
 =?utf-8?B?TXdrTTZuOFZLQnFvSnR3UC9VRU9CQkJ6RlozOEluSzBhK2pubXdTeUFQL2lL?=
 =?utf-8?B?MGllSU9JeDNOVzZkMGRXOFFING1hT1BPTHZLS2hONnpFU1JuZW1rTThGZlUv?=
 =?utf-8?B?aVJzT2M5L3piWStFRmZra0lSNUd1aG9DZVlvVDJmTHpIejRqL0tMUDc3QjVu?=
 =?utf-8?B?YnZrU0Fxc3ZIT1RNYkdteE04ZEMzVGU2S0J5ZERCUzVYemh2Qk56NDZNNTI2?=
 =?utf-8?B?RjAwMCtWWHRPeDBXZW1EdlhmakdtMHhFZXVrSmZNU0pTZFI4cURtUXFWdlpQ?=
 =?utf-8?B?MmJQZ1NES2tZbGhSbU1HQVhQeGMvWFd1VlVobFF0c2I0a3VnaHMyWGJ6cVBl?=
 =?utf-8?B?clh1NDJidG5ycXhUSU1Rc1dRYmNjOUdPWisxZFhkbHl4aU9jVjhUVnB1YkRx?=
 =?utf-8?B?NmJqRUpPOG10allMd21qTEpzRm5kK20xUEhHWktoZGEyYXlEL1poMk9CRTRs?=
 =?utf-8?B?ZWlEWlNTR3pYMFpKNXpwQUl6V3o0dldLc0hhNkJBMThlMmozQ0tVMmVhTXhz?=
 =?utf-8?B?WjFHNEJ0Snk1QUMrMHlFY0xvQ2ZVUGJObkUyWC9vb09BeWRNWUJzV2dZV1Iy?=
 =?utf-8?B?Q0NpeWE0UXBTakdJWjZ6TWxJcWRqTXVPZHVoKytjY0JHWU9vcjVQTUFNMitJ?=
 =?utf-8?B?SUNUOTYzSlhFSTJCQWxkRFFadXZ2dXdHckdwT2g4bHFlSjZPcGlBRjYvUjlm?=
 =?utf-8?B?dnNBTzdlbm5Hc09VMFlNRXh2NHhPK2VBNldWbnlGSjdUZ3U5Uy9ydz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7f2032a-01ff-4460-35e7-08df55fcd232
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:00:45.9722 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rskWhfEvUn8wP16l/+EBwINQqpf7iAZXLkSmRd1OYQ5VJkznK/xGvCUVR0c6JjmLLoJ8Tjrk4WibFQBSHnKD9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8222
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 04:44, Lazar, Lijo wrote:
> 
> 
> On 09-Dec-26 3:38 AM, Mario Limonciello wrote:
>> Scripting software currently has no direct way to tell whether an amdgpu
>> device is an APU or a dGPU, and has to infer it from heuristics such as
>> the presence of other sysfs files or PCI IDs.  Lower level software
>> could use an IOCTL.
>>
>> Add a read-only apu file that reports 1 for an APU and 0 for a discrete
>> GPU, and document it in the amdgpu driver-misc documentation.
> 
> An indirect way is - for a discrete board, we keep a board_info 
> attribute. That will be missing for APU
> 
> https://github.com/torvalds/linux/blob/master/drivers/gpu/drm/amd/ 
> amdgpu/amdgpu_device.c#L386
> 

Yeah; there's a variety of indirect ways.  Another is to look for 'rom' 
file missing or not.

I think if we don't do this patch we should at least document the way 
that everyone should use.

> Thanks,
> Lijo
> 
>>
>> Suggested-by: Krzysztof Wilczyński <kwilczynski@kernel.org>
>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>> ---
>>   Documentation/gpu/amdgpu/driver-misc.rst   |  6 ++++++
>>   drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 26 ++++++++++++++++++++ 
>> ++++++
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c    |  1 +
>>   4 files changed, 34 insertions(+)
>>
>> diff --git a/Documentation/gpu/amdgpu/driver-misc.rst b/Documentation/ 
>> gpu/amdgpu/driver-misc.rst
>> index e1a964c3add2a..b5648d96635f9 100644
>> --- a/Documentation/gpu/amdgpu/driver-misc.rst
>> +++ b/Documentation/gpu/amdgpu/driver-misc.rst
>> @@ -50,6 +50,12 @@ board_info
>>   .. kernel-doc:: drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>>      :doc: board_info
>> +apu
>> +---
>> +
>> +.. kernel-doc:: drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>> +   :doc: apu
>> +
>>   GPU Memory Usage Information
>>   ============================
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/ 
>> amd/amdgpu/amdgpu.h
>> index 9d7fa1aa63a0b..5c0cae9fa86d0 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>> @@ -1357,6 +1357,7 @@ int amdgpu_in_reset(struct amdgpu_device *adev);
>>   extern const struct attribute_group amdgpu_vram_mgr_attr_group;
>>   extern const struct attribute_group amdgpu_gtt_mgr_attr_group;
>>   extern const struct attribute_group amdgpu_flash_attr_group;
>> +extern const struct attribute_group amdgpu_asic_type_attrs_group;
>>   void amdgpu_set_init_level(struct amdgpu_device *adev,
>>                  enum amdgpu_init_lvl_id lvl);
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/ 
>> drm/amd/amdgpu/amdgpu_device.c
>> index 557292ea265f7..e7a9dded71c39 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>> @@ -372,6 +372,23 @@ static ssize_t 
>> amdgpu_device_get_board_info(struct device *dev,
>>   static DEVICE_ATTR(board_info, 0444, amdgpu_device_get_board_info, 
>> NULL);
>> +/**
>> + * DOC: apu
>> + *
>> + * This is a read-only file that indicates whether the GPU is an APU
>> + * (integrated GPU sharing system memory) or a discrete GPU. It returns
>> + * 1 for an APU and 0 for a discrete GPU.
>> + */
>> +static ssize_t apu_show(struct device *dev,
>> +               struct device_attribute *attr, char *buf)
>> +{
>> +    struct drm_device *ddev = dev_get_drvdata(dev);
>> +    struct amdgpu_device *adev = drm_to_adev(ddev);
>> +
>> +    return sysfs_emit(buf, "%d\n", !!(adev->flags & AMD_IS_APU));
>> +}
>> +static DEVICE_ATTR_RO(apu);
>> +
>>   static struct attribute *amdgpu_board_attrs[] = {
>>       &dev_attr_board_info.attr,
>>       NULL,
>> @@ -395,6 +412,15 @@ static const struct attribute_group 
>> amdgpu_board_attrs_group = {
>>       .is_visible = amdgpu_board_attrs_is_visible
>>   };
>> +static struct attribute *amdgpu_asic_type_attrs[] = {
>> +    &dev_attr_apu.attr,
>> +    NULL,
>> +};
>> +
>> +const struct attribute_group amdgpu_asic_type_attrs_group = {
>> +    .attrs = amdgpu_asic_type_attrs,
>> +};
>> +
>>   /**
>>    * DOC: uma/carveout_options
>>    *
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/ 
>> drm/amd/amdgpu/amdgpu_drv.c
>> index 60d1c194d8cff..df602b9bbdea8 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>> @@ -3272,6 +3272,7 @@ static const struct attribute_group 
>> *amdgpu_sysfs_groups[] = {
>>       &amdgpu_vram_mgr_attr_group,
>>       &amdgpu_gtt_mgr_attr_group,
>>       &amdgpu_flash_attr_group,
>> +    &amdgpu_asic_type_attrs_group,
>>       NULL,
>>   };
>>
>> ---
>> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
>> change-id: 20261208-amd-staging-drm-next-6015a363c743
>>
>> Best regards,
>> -- 
>> Mario Limonciello <mario.limonciello@amd.com>
> 

