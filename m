Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1088606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xFXGomXe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19CEE10ECA4;
	Wed,  9 Dec 2026 21:23:31 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010015.outbound.protection.outlook.com [52.101.46.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E264A10E683
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:23:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k6I2QcifuLuMgvxV4wH4+0EBhXzvAZDpx2dGHEvIL/hZ24vuwKFqZ+0NSDx1eO4nw/oV1RCal2Rsf5CT328XS8lXyXAUf9XHvSeW8fcq+5wYBdoYuNxeBBw1OCzHWPG5csy/BtzYjC7DC9ua00RqjqN0aLVKat7aN77CPpQoHvCdiQUGnJvF3mNUczR0uAbiCvQVAbgE/BZqzbkjmGYHVsnfEWqbM0tRxo5nqq7x30goWJb3AE2dQZUyjGktBHO+EAh4PtgmmhfuJx5lYNcFujSzEjcasXSyE3boxk8NJuw9ip89QOuAcizpuhOAAVRz4FgUiDcBFn5Z1FO+Z5Yk9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uK19VdUMF/8hL1yUZJdch8LU4l5jFE1wprwRjEM1zzQ=;
 b=wbnsGlBRsgV4orlPXXasqeh3u5cUb0r6cE3IcYFFWCz+L+bo6uZ5VDaYuwBZkW+ZBAsUJBTxx1ckUqwN9CKPTuzE2f6oawQGg+hBXcGmnVgncKKouOyCaIT8Wu1jgZcZ9QLcTnIg48NURUTkK5ilqxPNRssMT9ngaK7MS/O+UQG+Og2kkx3cUyV4/fSVkWE10EA7UAHGPaVd7x5Efz8xUWLVI1eQioY8LZc62KSOePEycLSyseTdx+Fr4tV1+QlEnJsGIwUiSKxYM0ms24y8HyJrfF4MgneehOwSqy7Ms+DkQ3ShmEbatmoi5phK1EaeyJ7bw6HNDONTSFn2BvmjLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uK19VdUMF/8hL1yUZJdch8LU4l5jFE1wprwRjEM1zzQ=;
 b=xFXGomXed2P5TitfNpvwREvAiNlojY1akNtcMe2cRAbbe8oIjqERXhcof8z7GQPRypaAvT7oH+u4hhbj7ApZp/nQQjjkikUyaxm9LO59TnbikImUBWvYX4hu5fEmKHJlxWElI2hYx3C2KGdFCESqLQvNNGrQGqPTbcOC6YCAiwY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 DS7PR12MB6192.namprd12.prod.outlook.com (2603:10b6:8:97::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 9 Dec 2026 21:23:17 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:23:17 +0000
Message-ID: <a7ad14ae-abb1-4eb1-8501-eb37f456a5f1@amd.com>
Date: Wed, 9 Dec 2026 15:23:15 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: add an apu sysfs file
Content-Language: en-US
To: Alex Deucher <alexdeucher@gmail.com>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: "Lazar, Lijo" <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org
References: <20261208-amd-staging-drm-next-v1-1-c69f7abdb413@amd.com>
 <09ec55d7-4cde-4e8c-a01d-09dbd3b77e58@amd.com>
 <12ef1706-b43f-4c93-b7d2-9e3978c18e18@amd.com>
 <20261209145111.GA1974478@rocinante>
 <CADnq5_NPe0r3dU0pWd3ahGqaPtE7LoEQJ=T37peZdFKGPEixkQ@mail.gmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <CADnq5_NPe0r3dU0pWd3ahGqaPtE7LoEQJ=T37peZdFKGPEixkQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH2PR07CA0061.namprd07.prod.outlook.com
 (2603:10b6:610:5b::35) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|DS7PR12MB6192:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a175c93-22fb-484b-c1cf-08df563aa3d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: uthKH0ut3wBt8ZW5TZvZ1ODfQuxLc3UHs5GvRdQqUS0Q0vrorDnBla9P4xsmgABa/0XxzWubAjpSfiYnmJilOaU9T0k+QA5m1DngMZv/AynLitb6lS1Vp8+i32XgKh5X8BGg3l4t6NvaOUyci+JG0H7xQCxqR6u8AUcHLr+wQL1WNIguGmi4cx9V9E+QiGXWbnjvR3D9V4HG0z/o6JlEvAQ4myHj5U7tRmONQYj9Pb+VAr++klhktxkllXfhAbtLu7swY1vSHU2PEH8z+oNa5vcgyzjTBph+4tcw6FdLLuJ+MujCy1I3ojo6H03DwlSNmkt2CmvjocZOkkWdBImslCv4eTQstNCiCTI13jimdeIzfZPIQlIwZrNWuK0oaxBlVt1eHV5faB/f46BFkYQ0KRHf7igSA4qo4PTcmaHEBM18anEzJSj4v7fAwrgBSL7lH0+W4r7nzHWhFq74ZotWBfWrKyGHu72y/MTnKPYpNLqu1VJCnD1nLiBLQhHSJArnzc+C9I9AveNQUbWhoGcfO6rLraEsloT1rWRKyR2ujqr2YVYvISU4UjDrUrBfF0vcF7y2uvII2sgrnrel9u9XC4PmaNLZ+BLLqSEJWu+Vhbngq0w444/NNMiydAIkgYpn
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5867.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?em9JK29UTlM4NXBGVlpTYTF2Z2laS3lTUnpYREFtQ1JDbFBNMTJCMWNTSDc3?=
 =?utf-8?B?K0NwZU8rTE5SU1VVK0ZOR3hqcjkrT1MwNWIvM0J2YmJDWEZaSHI0SXJ0S0FP?=
 =?utf-8?B?VHRIcDI3UWlEUUdyem9aRVpkNjdBVzVXVWZCa0hHQlZVQXBzbUQ5TkRGdUxi?=
 =?utf-8?B?bmhoQnY4ZVlsNEVkT24xL016VXMrZ1ZwZDdaTkVnYVJOcFFWOGV3a2NiR1hx?=
 =?utf-8?B?N2tDbXNiT05hdG5VcEJEcFNkelNIdzh1ZXJES0xYWnlwUkRzeXFhVWdnUjFw?=
 =?utf-8?B?YnN0OTE3VzhoVTFKa05zSEIwQ00rZ3Y5c1RxSVNJSE9oYUJ0RzIwL1JwNXRN?=
 =?utf-8?B?N0dobWFxVFZPRG1xc0ZYcS8vbHpjN0ZoTmp5SFEvNjE4aW02QjBMTGdtbHU4?=
 =?utf-8?B?ajJKMDNrT2tYaHN2Q3gxOWNQN29KU1JkTFRJT3h5VWxIU29mczFzNVdzOU1O?=
 =?utf-8?B?NjhydHd3SnUrOGk1bEh2azM1WGZzaXh1UHZvWGVmaDc3Qm9XLzBlRXNsMTZw?=
 =?utf-8?B?OUR1NTViS3VjZzFabDE4alBFdVE0UW9NaWhBM1lieWRqckUyajhwdHZsNzV0?=
 =?utf-8?B?amdGT20vdnloQXJrRFFaQWFOemRUYVpQdG9SU3AyZzh4QXhlSlJGbzJ3eCtI?=
 =?utf-8?B?Vno5MGVzTjgwNFYvZEhVMlVYZ2FQZzFkSmI3Y1NlbUxVVWZoWUZzdWhIRVFL?=
 =?utf-8?B?YjhIRUZBc25HY3E4QVRydmplK2JJOW9SUXU5dFdFR3ZMSkVQMC9rbElETEN2?=
 =?utf-8?B?aUVLWFpUNHhkTFpaM2ZVWVlGQmdmMmtRdEtlQXF6TkU3NmZ2d2RRUXV3Y2Vk?=
 =?utf-8?B?NDh4eGxQRUM5MWpDUTNKUHV6Vm1LTXBTaGJQYlcvNW5iQjhVclZYVlppWlZK?=
 =?utf-8?B?b29TQ0c1RWRmb3FCWnd0ZDE3K2Rxd1JaMTlhaG1kOVoxZUFKck41Q2QwTUN0?=
 =?utf-8?B?M3hUNWMzOHFBUTdvKzA3aEtCZXVKSVlTSTlSaERiL1Q5dHk0Y2J5WmxzT2ox?=
 =?utf-8?B?MEVyNk1RKzlIc1JQaC9hcmhRQ0Qxbm1mZmFCWFU5c21IcnFQYlU4NWNzM1NY?=
 =?utf-8?B?MFFla3ZJeENFSVZOSmNIbk9hcWh5a29lK3NiRlJEN25leDNhVW5WSWNpRlk3?=
 =?utf-8?B?RGVZQ1BQMWtpSnlhNnhKTGQ3dndYNVN1YUxwbHNMbGdocEdnbFgwY3VITkVn?=
 =?utf-8?B?Tmc0ZnBaaVhHeiswbSt0aWV3Z1dlZjdrZEt0R0xkaDlwQ1BJVkxNWDJNMFVl?=
 =?utf-8?B?RzgwTlFXcjZiaFBZdFVpQnIxS0FkTWhaaUNMSHBUTFNXKzgwdFFrcEl6emtw?=
 =?utf-8?B?UzJ2MHJwZk4rMi9Sc1FzSnR3SlZkenNhck4rR0llN1NoWXBxdzBJOC80cUZO?=
 =?utf-8?B?Q3dWa1I0ZWF1aUpXT3diWCsrc0hYQ0FvM1NveVExZ0lwZHl0c2J1dmw2L3h0?=
 =?utf-8?B?TVhuNUN0VUI2SHc0UHlPSEo5WVBKUnR0RVdQSWxJbUg4clozdTd5MGtaZXVm?=
 =?utf-8?B?U0c2TXhnUVJrUjRTTkVCZm04U1gwdjE3a2lIMzRmSTI1cFhJRENtOTY2dVM2?=
 =?utf-8?B?QlhyRG1kRUhBclZQdnZ6YWtzTmVXYmRrT3MxNmlBeGwzZXkzNG80RGFtcVNR?=
 =?utf-8?B?TGJWdlhGUjM5WDUwZi84RnlyNnJmRWFya1laOXIyQXA0K1FxMWlWM3ZJYk95?=
 =?utf-8?B?bmZFbFdaTFdiVEVJRFltLzNvNXNQclBVdDR4L0tFR296TXkrSzgvVTYvMWxw?=
 =?utf-8?B?MUsxSkZQWVVGdDR0Uk9WVUJmTmFtbW5JV1BQbC9CUlhyU01oTUpJSkhrVlRx?=
 =?utf-8?B?YVVPblBTOC9raWlCL0M1cFFzOFBLWnlxR0JVWVcyL3BDNTFOYXV5c0Zrd0RH?=
 =?utf-8?B?VGJYTTRESmdhNDIwU3R1S2ZOSUpOdjMvdkMrRjNaY1RBNGRCT2FZcTJnSEtm?=
 =?utf-8?B?WUJtWDFZSXdDeE9uQ04yanJJd1BGUlRCWm5hRkFiVitXUWg3b2FZUFpQV3dp?=
 =?utf-8?B?NDFhczE4ZjBXcEFSZGYzNDZNQ3JGcTRMWjZsS2d4QWdmYnVnT2t6YkhZYzJa?=
 =?utf-8?B?bUIvU3E0VWZIdVVkWEVFaXQ5aXR0MWl2WkdONmxsWFhtR2xJWExPb1JPVVZB?=
 =?utf-8?B?UDl3TGl0bC9QdjJPTE9UOS8yUytEZW5sT25rVS9NaUo3QVhJTm94S0swUUZr?=
 =?utf-8?B?V21aT05vS2JFMlJXQ0lzV1E1ZTBWWE02ZFB6TWhRTTY2YXBFVldkY3JzYlM1?=
 =?utf-8?B?UXdDUHp3Ym5TTUpuL3QwNEhzVlNxb2N5NEdoaFlsU2wvTFRDNTBxbHNTVGpa?=
 =?utf-8?Q?F1qfxXTeJ0tEptJ1Np?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a175c93-22fb-484b-c1cf-08df563aa3d3
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:23:17.2516 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1BbfeKfWChlC8Oj0LckhTiaEO4/92CL9r6d+NKlBlf+cMfIrpZEEZ/OwIzPGxB0lC76W0E9zUWNioS2CbL6cpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6192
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 12:52, Alex Deucher wrote:
> On Wed, Dec 9, 2026 at 10:26 AM Krzysztof Wilczyński
> <kwilczynski@kernel.org> wrote:
>>
>> Hello,
>>
>>>>> Scripting software currently has no direct way to tell whether an amdgpu
>>>>> device is an APU or a dGPU, and has to infer it from heuristics such as
>>>>> the presence of other sysfs files or PCI IDs.  Lower level software
>>>>> could use an IOCTL.
>>>>>
>>>>> Add a read-only apu file that reports 1 for an APU and 0 for a discrete
>>>>> GPU, and document it in the amdgpu driver-misc documentation.
>>>>
>>>> An indirect way is - for a discrete board, we keep a board_info
>>>> attribute. That will be missing for APU
>>>>
>>>> https://github.com/torvalds/linux/blob/master/drivers/gpu/drm/amd/
>>>> amdgpu/amdgpu_device.c#L386
>>>>
>>>
>>> Yeah; there's a variety of indirect ways.  Another is to look for 'rom' file
>>> missing or not.
>>
>> To add a bit of colour here...
>>
>> The idea here was to have something simple, easy to use and always present,
>> such that we wouldn't have to handle odd adjacent attributes, any sort of
>> path presence or absence checks, error codes (e.g., do I get -EINVAL or
>> -ENOTSUPP when I access this attribute?; both are pain to deal with from
>> shell scripts), etc., or as an alternative having to write more/dedicated
>> code to query ioctls (which would require some environments to at least
>> have large Python or Perl distribution installed just to query a single
>> data point, albeit not really a kernel problem, I know).
>>
>> Hence, the "apu" on AMD platforms, and perhaps "dgfx" on Intel for i915 and
>> xe, just to keep things aligned with vendor-preferred nomenclature.
>>
>>> I think if we don't do this patch we should at least document the way that
>>> everyone should use.
>>
>> If not other way, yes. :)
> 
> Can we add something to drm/accel in general rather than having each
> driver roll their own?  I think a dGPU check makes more sense because
> I think there are probably more integrated GPUs out there than
> discrete.
> 
> Alex

Thanks for the suggestion.

As it's more generic, I changed the names of sysfs files and what's read 
and applied it to all drivers.

https://lore.kernel.org/dri-devel/20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com/
