Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA95606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 09:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TfkttclT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6EC310E264;
	Tue, 15 Dec 2026 09:54:28 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013007.outbound.protection.outlook.com
 [40.93.196.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7FBAF10E157;
 Tue, 15 Dec 2026 09:54:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ALdJGQU9PHvJDh8NFAejn+TLI4ykkKQb3S734ssKABEdSyDKCzAcA05qLq1ilwR14ljb9ejqM6XBoojSA0nQH11sdhtM+TlxEkC8I4faqVBCM0yswxQBhzXoKXd4uOsBLyVSmQmmSBmGA9zbVPUU3e1ns4NtcYOyV9gvoHBFDW1HqLWRXTIdl9JKwXlniYJlYnlo/yvSIKE933z34kjrDp7W+9EFOu+aAfQq26FuZu00qlEa1a91gH2RZT69nbpvf8/T/DgPkZQe9E4drWcBlLXzWf2Sjc5EkSXZrtjhWcIeLjzi+XczY8kgVQBDvYS+ZI3bMPoe9On2PFQm6dOgQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZL/9p9mtTB2pATG79exMgX6k1Svi8VUczJrGqAkxHHQ=;
 b=uCTWI2N6KDTeWVabef6rTQApLqMybl2GrptYeoDm0+c7rpYqRojEh6VnFWT+Q1b/VC0jy9zoY2mdqfzBudyNSKHHk2kyDwwJygvtYb18FerT5RXeN0THtSUNVCUqBq+IZ3yj6IaxhkSfNy2OpQOjxxR+Z5Y2Pf/h5UTw7lnCe+qTruVJviaNdXFEtGPBeZY7RfwrGjviVBcuKoNQ3wyPU/oRq6DsAXuarctGbyLTdglvvxc+DaCJ1qHg/L7gZZyv8fkIjuKmk3GfAFDV+MLosuQMsYafYfhYti/v5GFDJdh2m0O9thslSzYggL9Zd4G3PG90FluorchMCoImv7VCXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZL/9p9mtTB2pATG79exMgX6k1Svi8VUczJrGqAkxHHQ=;
 b=TfkttclTgc11uwSikl/K+HWLrQacv25TnMM6fEu5JOMXg5w96auWJ9oQkWbQePaJy5nbAwl6tElyBMPvGVWa7nox0LK6jzYEEjg2SxlQR2iL/dpBS0acfm/fF5t09law15YeWTsoluhy5XTzV5pVnuDkGJCe6BposIRewulfHdw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by BL3PR12MB9049.namprd12.prod.outlook.com (2603:10b6:208:3b8::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 09:54:18 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 09:54:18 +0000
Message-ID: <a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com>
Date: Tue, 15 Dec 2026 10:54:13 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: Matt Turner <mattst88@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>,
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
 <c29076b6-0375-4c03-a361-45d4d4078956@amd.com>
 <CAEdQ38FZ_67DXCL5PwchAru3_OgJtxZQO9UPuA4giY2z5T4iWw@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <CAEdQ38FZ_67DXCL5PwchAru3_OgJtxZQO9UPuA4giY2z5T4iWw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR2P281CA0060.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:93::16) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|BL3PR12MB9049:EE_
X-MS-Office365-Filtering-Correlation-Id: e3046ba9-50d8-4f6c-13d7-08df5a916289
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|6133799003|56012099006|11063799006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info: nI3XXHrdyRLC1EkA+ebTYyccZYQl8ThgtvHMQVVmmbGJxJEcI2XwC98VZTFC1UqEEq0tNKiAl7X2NydB9rqYrDI+Q0HjK5v+UaSkhv09KAVDA2ln7Q6my9n3eXYGtrSLhL51KAjm13FVvaCzmRWB+/Jj/1RENuGR/rXHADLasr1OQFUcjKwsxSSSeBfhZZcW8BQuY+KumrMZTqV8RnsgkR5PFBbz+UZF9rzueYs7Z3Iz1HtxhfD9eEsntw97Wl0IxYAXSWqwiCvzRs+wqZnEagTSs29CXwOh+90jusk21Blcu4IYSEqNHlRcY2b4XVuZtjNPYFZPpEuURBgva9VeAEYugmjweaDUQHxJ+ft099WoHwvPydsqa3kdxOeuxDRetLChMk6oICvezw0znTpnfwlGACvwPR7h6oqJN6q26IDlYzIq05LDUdbrAw4TDKwNqlItseMma8TzoE+ttEelVGmHSiIM/BTqR/I35MSlcGvcGeEqTiOm+Z2nk4mT4UwNeVnFkdJTnk/luNTupoq2NGiilgWm9dWZC/XScWlgLomGs9Q6T1uFefJL5uc1s87dx/CZB5kp7abKtfuQ2RfYjU/DYTa+JaXWXbHnNLqfUZQyS/eX12HUA+4caNw4OxRZWniRuYex5Ir6DAHIqSz4vjNIeC56HP6zNbA5BJ4/Yvc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(4143699003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dyt1RjJwOGFHYXY1NjlGdnBjb3dBK0xlZVVLdzNzaVdWQkcyUDFyaW9YaTBV?=
 =?utf-8?B?SWhOS1U3L0hTRDQxdnNSL09CbzdGYmVwejBvb1FyYW1xMXArWTBKS2JCRWFY?=
 =?utf-8?B?WUtrbTByeEo4U2hqcEVYMTNyeGRoSGNMYnA0cjdJSmtueCs2L3Y4ZExSKzYv?=
 =?utf-8?B?dU5XTzVRZ1dxTzhBS25ScDgvYzBJMW5NNXFaN0p0clNCQXBLZW1Ic0xnNTcz?=
 =?utf-8?B?UDJ2a2ZtVHk4bHlrU29IcU9MMUZQWnY1SWxNdVJ0ajU0TG9OUXdMcDlsQVIz?=
 =?utf-8?B?ZitsNDNoREVDeU9xN3lUbFV3SSthWEZNc01kTzM0QzJZYkRoNFZaZm1FdEhR?=
 =?utf-8?B?REZsTWNRYnZ4UW95RkV6UGIxYU94N1BVRFZ4UFRNWXIyN1JmM0daOXZIa2xU?=
 =?utf-8?B?QlAreXdHWjRobGR1N0dZZFBJUHE0c1A4blhpVW51YWhRSk5uYnNYNFNuckgz?=
 =?utf-8?B?bU5EOWV0cmhocDBDZDJseHFnNHBiVDJ3Y1lNemxKd2ZxanhuWXpmZ0dCNWpN?=
 =?utf-8?B?ZzNPQVVLeEpvK2l1TlRPdWJCM2s1SjdhZFhmYTErTTZLRk1kblJDQ2gvR3BF?=
 =?utf-8?B?M1VFbmQxV0U0Rk14clVoakhYK1N3ZGlMUDFIQ0lPc3RrbE5xNnJYVFdDTmZV?=
 =?utf-8?B?dCt3RVF4TXNsNDIyVU9oY1NjeDZGK2tRdHR1ZEg2Y2QwU25UNVkwZlZ5RVor?=
 =?utf-8?B?Y1U3ZzFQMy9UOFgwS3VsV2RNSzJsRUdnMEt2ZExhZ1ZackpWemNjaWhWc0d4?=
 =?utf-8?B?eml3QnV2ZjlaWUNsTzEwTURpV1c1Rkl1Y2huYzNjQ3ZOL0ZaWEk4QSs5UmRP?=
 =?utf-8?B?M0lMTDZ5Y0pDSVZrLzIvSGU2cm1YcmNQb2RPRGJUckZrV3hESU5McnRQbUk4?=
 =?utf-8?B?UjV1YUtYeHFVeE5aRTdPbG1saDdvYWxiUkc4TU0xTkJ4RXdnWHZCZlk3U3lK?=
 =?utf-8?B?SWFqMjF1NlFYMkkvL0EyU01PZ3ZnYjVuK2pOMW8wQlpEeXhtSDRoVXFFSzFw?=
 =?utf-8?B?bi91RG5XSTNEdjlQVlhsUnFka3hXWmlyNlg4Z2l1ekVsNTJNeElZUGxaM1hy?=
 =?utf-8?B?aEdYazJNVEpMcnNxQ0gvVDF1ZDlMdEFkSjNQS1J1bjA1U2hTSHpOWEpkVHU4?=
 =?utf-8?B?N0x2Tyt2T09xYTlqNjZDYThpeTRSQS96cXhQckFVZWRYeGNvKzFGd0d1eVdr?=
 =?utf-8?B?TzlPRkFET2tnRFpuUlArOEt0dWFXUUJuZTdqcVFsdnFaa0NaV0dLRUltb1d0?=
 =?utf-8?B?Z0N3dzUyTUU1RFlYeERrWmdxQStUR1pRb1p1VjM3VHlyWVYvZnVQUDRhL1F5?=
 =?utf-8?B?c1h1azN0TjZ4UFJMZUdRaEk1ekRUcS9IWVF2SEhzbUp1OVR0UDA3dDljQW5v?=
 =?utf-8?B?UXRJd25VVVY0bWNtRjNXYWF5TzhrNjB4Nk4wMXZYamN1bmNuOHR5R2xYVEkr?=
 =?utf-8?B?cTdIeTBxMmRtN2lxREpweE1ZUGErNFhnYkQ3di96WlZMQXJvUEVVNnVaRy9F?=
 =?utf-8?B?bUdsTGFudEZkZHpVbGlscXJLV2RHVEFPSHh0b2NPbVdrVGJnU1NzRUhqcFRS?=
 =?utf-8?B?c1NnUDhGdzFnMzNCenY5UnpqUjBDZ2JFZHdUUjlMZkREMitLelpSQ2tNOVVr?=
 =?utf-8?B?UUFIU29ucmpTVWdBOFR1Z2x6Q1JLUWtjTU9FV2ljVnk2OWZQL2ZVMDBvYUxV?=
 =?utf-8?B?S2pKUTZwRWg0Mlk1YnRTWW9QSFZjTXZPcHpJNUR5L2J3TTVZRzNEeDNCU2J3?=
 =?utf-8?B?enhhWmM3aEJjaFB1bFJVMjFabWZTdEtQc2svd3lNSmFPWGg2MnM4Sko2cytl?=
 =?utf-8?B?L1BqNSs1a25mMXNES2JWYkZsdE90SmhuQ3licDlVS3RMR2x6dDF3bjh5Snov?=
 =?utf-8?B?dVhSb0lsK2FzWmkrMGtvZ1AzWlVhbzNGSSsvWDJQVFV1U0M5eXZGNVBRZ01S?=
 =?utf-8?B?QlF5YVdBVkhNK2w5dU1zSVFLVjhHZUxNYmVVZWdQb3pqU2xOSjVhVDByMU9r?=
 =?utf-8?B?clJCMnlUaVh1NGJtSkJXRnYvREZHRThCWmZZVHBpVEtwVXh1VWdQd0FYa01L?=
 =?utf-8?B?empLdlpFdnExL3REQ05lQ2RubThLY3VLMDdtWG5XN3FNZktGYlBoZHJPeTQv?=
 =?utf-8?B?dmxnT0xFNGlhMTFvWUQ2MGdLZndpSTdma0ZCS05KclVLTTYyM1VQM1AwUWxt?=
 =?utf-8?B?WkhVN2hERUJmTWloSHlxOFd1d1pkM1cxNWxoa21NSGVZUitBTkYzSFNnM1hi?=
 =?utf-8?B?ZTMyaW1KbE4wYk5hRHY3MlJIUEs2eWIvbmM2N0EycVBEc1ROTHEydnduNnVX?=
 =?utf-8?Q?CU/A/ri5e6avA9GMD6?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3046ba9-50d8-4f6c-13d7-08df5a916289
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:54:18.2568 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9mrJ7vJ+N2Aek7rFBzfR1R4lEojqWYvqaBOiGUEawkQ7cy8Qvddv831mxOhOgzKu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB9049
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 22:09, Matt Turner wrote:
> On Mon, Dec 14, 2026 at 1:48 PM Christian König
> <christian.koenig@amd.com> wrote:
>> First of all the worker must only be sheduled after the reset is
>> completed, if that isn't done then that is clearly a bug.
> 
> Right, amdgpu_coredump() queues it from the timeout handler before any
> recovery has been tried. In v5 a separate patch fixes that:
> amdgpu_coredump() only captures the state, and the worker is queued at
> the end of amdgpu_job_timedout(), or at the end of
> amdgpu_device_gpu_recover() for dumps taken during the reset.

Thanks, that sounds reasonable.

>> Then it is correct that we should hold the read lock, but we shouldn't
>> drop that until all VRAM reads are done.
>>
>> Otherwise it is possible that a new reset starts while we are still
>> trying to dump VRAM.
> 
> v4 held it across the reads of each IB but dropped it in between. v5
> takes it once and holds it until all the VRAM reads are done.
> 
> It still has to be taken after the VM and IB BOs are reserved, and as a
> trylock. amdgpu_userq_vm_validate_and_restore_queue() reserves the root
> PD and then takes reset_domain->sem for read in
> amdgpu_userq_map_helper(). If the coredump worker took the semaphore
> first and then waited for the same root PD while a reset was waiting
> for the write lock, they'd deadlock.
> 
> A blocking down_read() can deadlock as well: amdgpu_pci_remove()
> flushes the coredump worker with the device lock held, and a PCI reset
> takes the device lock while holding the semaphore for write. If the
> trylock fails, a new reset has started and the dump just has no IB
> contents.

Uff, that won't work like this.

We can't wait for a worker which holds resource locks with the device lock held even when you convert the down_read() into a trylock.

That is just fundamental broken as far as I can see.

Is amdgpu_pci_remove() already called with the device lock held?

Thanks for taking a look,
Christian.

> 
> Matt

