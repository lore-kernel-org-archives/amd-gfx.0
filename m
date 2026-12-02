Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C18C606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UiXJIxr3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B877011226A;
	Wed,  2 Dec 2026 15:32:16 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012067.outbound.protection.outlook.com
 [40.107.200.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61F2511200E
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:32:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sVp+AbxbPTgrngupQnHsCa2oloSmwds7JT41fDhaQshnNOg3vdI15QcsJzZ3AAA8hUe+l7UzBYBSCveeaA7PggdmhoOGThYE7Y6udEc3WSdJEiT9ZVgY2BDL0g7hbOa9sVoms1czMhchzUrKGJIZSqKeCwV5QRrIIpbJYk/Bs3unzLpGATvwA3xSUvgMrZQIzq8luUv/Wu8YQdibaEHbgHBobOwEioxOTBPsw2+7EI2LZqEnVg4SeMm+f2pJLHJggufkSXp5B9X5zvXg9sIAFImuAE0SnHJdSzzDo/qHoyPCN4K2JYLa/HyCKGl+VJMxc4wylsnu8rvYc9mMA0TzgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SOHl9BjQx0fW2OGRNFQlFSRQA8bTYyfe6+AzS34Lkos=;
 b=aSD6MTpCwpGln5w6dkdyYO8P1uLYFq6784Z/+oDDqRPbl2xiFFojDRNPqEdcafL6tVIC8S2/RzaMKtz8pqS7XeXVb8S5hE85psw8h2aGX5dMlB3WOml+8C9oMb5I/OlYRPy40I4XLIN7tanynL2AUVBo9EO6PbZr0O2VaSyaMzEMQVJPdJrihqQwSdpp0SQVeaqnPi0bn39oXRLTO4n7dvXqELrhs8JwFSGW028ZHa5s30qseiT2R3AF0PixrvEcmeGGVmldFWU9g3SyiJO1CTKUAHuhs3rEn2OndHJd2ea/pBpTnY51EHy9pP+F8/XTUw2yXpQp+3ahRI9r2MdEaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SOHl9BjQx0fW2OGRNFQlFSRQA8bTYyfe6+AzS34Lkos=;
 b=UiXJIxr3i/hn3+FJm9+1SZO8Ch5ZaHtPJ3weteU1IWo5axEdsiN16TsoOGR3oJGn3j8V8/xq8bzy6/QX7eqBKymcBFrQVyRpuS+l7/O7o4P+c8dhXPFpY+B9Lzj/9U+LwKWzMuRd6HK6SfeHcTo+uIf1qlszUCOZ4RaL2POgZmU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA0PR12MB8208.namprd12.prod.outlook.com (2603:10b6:208:409::17)
 by DS3PR12MB964154.namprd12.prod.outlook.com (2603:10b6:8:438::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Wed, 2 Dec 2026
 15:32:07 +0000
Received: from IA0PR12MB8208.namprd12.prod.outlook.com
 ([fe80::dbd3:cc22:a850:dc1e]) by IA0PR12MB8208.namprd12.prod.outlook.com
 ([fe80::dbd3:cc22:a850:dc1e%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:32:07 +0000
Content-Type: multipart/alternative;
 boundary="------------7ECSLhKBrA02OQton45uUrMW"
Message-ID: <ec59b1b6-b49a-46ca-83fb-95738d560cdf@amd.com>
Date: Wed, 2 Dec 2026 21:02:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 11/14] drm/amdgpu: Clear PASID ownership before event
 manager teardown
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
 <20261202095013.4175988-12-Jesse.Zhang@amd.com>
 <1bddf799-83f5-4752-9569-70ca2d8eacf5@amd.com>
Content-Language: en-US
From: SRINIVASAN SHANMUGAM <srinivasan.shanmugam@amd.com>
In-Reply-To: <1bddf799-83f5-4752-9569-70ca2d8eacf5@amd.com>
X-ClientProxiedBy: MA5PR01CA0200.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b2::15) To IA0PR12MB8208.namprd12.prod.outlook.com
 (2603:10b6:208:409::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8208:EE_|DS3PR12MB964154:EE_
X-MS-Office365-Filtering-Correlation-Id: e6544794-4931-41f6-1cf9-08df50896c90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|10067099003|261021121427099003|261022105027099003|261026140227099003|261021123027099003|261022075727099003|261028144727099003|261102123227099003|56012099006|11063799006|261009223027099003|18002099003|22082099003|4143699003|8096899003;
X-Microsoft-Antispam-Message-Info: kSIo2XVax+3kU7cz8lH31wGZ1jbb4xtA1SRE4Wd2bWG19pWOJJH/3+9lWeJyUroAD1idSw1BZh9qw4yT/RQN4JCKC0BeLBcKRN524tkWGBP4nmsiGL8MDQcbY1augI60SipoCzLWeYTw00gpx9aVzqc0+NQnZt+obNDramniKZBF5OJZM/8+QwPJQbRRdBfYyfIRv7ibB6XgcXP9Pd14xVGUqiXYXKdxJVB3HJQw3F3cZCUmpxC7aVy+U5lahNQnfpMi+Npiu0yV3jEAid8GTXaD6t3eWwptTuKuIrrIGy3vniDucLZgkj1JIHx2dcQlUoIId0oWLwntRebN/uM+fTL7XmJfzvTapy8O8Hd5mJ0PuJDMJrTmPiQOfzpdPAurGZPfMlphSKuEJwGeXHjm0ElxQkzinXHs5CHqooi78BgDkAytjChSVJ4iOgs60Ag1ckbxp1WQFs5rEgOxR1SxEGeq7CSG8zuYSvTicaU39eCi3Ek04jhVfFLQXHgNpEO3JATYUvyDCw8tmZU97iwYmSrmvy/KwZiP2q3noWZDC5bTzjhjz15Mto/0kUPo7Qb1QFgRSUffT2MZ9HCiXF5oTTgKUwrEVDSOhWqkYQakG6+kb9INt31VfcCcx8toeG5WyBtvfXR8I31+vrsj4V645gx5x/3RTVK9z1X5A9N2jxU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR12MB8208.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(10067099003)(261021121427099003)(261022105027099003)(261026140227099003)(261021123027099003)(261022075727099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(4143699003)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cm5KMDJEUmhwcjFxVitPUldGb25ZMEpwcmdzTGpWUXgwd3haTnk2MmF0YS9B?=
 =?utf-8?B?Mm1XN0d6Zkc3SG1LNWdLaWF2UjZXNWdSSCtSTjdQWWV2d0lVNCtRNUNPN1R3?=
 =?utf-8?B?bkg4ZE81ZWVmTzNCZVU4TXBpQW5YZnFmMWVrcndZUFhrdWY1dDhMMmNCdkNZ?=
 =?utf-8?B?RHNVSTdZaEd5MXRlay83UC9rbllrUmhwRStva1Z4RzkyWGFGWWt1SFVQbDd4?=
 =?utf-8?B?LzYxY3liK0k5VGp5ZnRGcHBMOVgvMGhyWHQ5bjI3RTNiRDZBTVFtaEVDMWRn?=
 =?utf-8?B?MzdCdnBNRUhxbDVoQWc4NDRzSmpFM3VkbzZjNC82cEJFVm9Uck9wak5ZbmJH?=
 =?utf-8?B?NkpZVWxWTS84cnZvTnQ1ZmRncEZsb1dYUkR5ZS9GMDdtMjhPdmJUaUxEWk5L?=
 =?utf-8?B?MEJJWGZ3NXhjVTdFNUJmTHAxeENreWpKVktCRXdqQ3hDNjUxVXJJWjZRZi9v?=
 =?utf-8?B?ajkrdmlLTlMzQU15MUlNMU15Z0tqVjFwaS92ekNSdG5FR0hVUVZhZXZHTXlo?=
 =?utf-8?B?MDJaWVlHMWRSWFF4ZnhQRlNsYVhHNFd1K05BUGtURjdSalNEQ3lSeVh4VFht?=
 =?utf-8?B?cjRvMnNRd1hKZHFsbTR5QXJ2S3RROU9CTG1IVDQ3cldTRWdDdjZTTG0zTm1k?=
 =?utf-8?B?bzNlMnVINk1JWHdhTldQUng4WFRUUGljellaWXN0NFQ4ZjMxOUNuSUhQK3dH?=
 =?utf-8?B?OXg2MzNLVHo0SDhGd3hsbnJhUXBpVWg4U3FPRkhiZHBRRnQrK0JCNnBOR2NO?=
 =?utf-8?B?UU1iTHoyWEp0elppZUVJWTdnWGtMemtPRTUrUXd3NHpMcmQ0c3JiKzZkS0I5?=
 =?utf-8?B?WWxKb2ZJblFVVjBNK0duZy9XMzh0RHo5b014L01LdnFETGNkc1ZtdHErWFEy?=
 =?utf-8?B?aFhNeWtCZXc3ZFF4bFZjWDJyUk9XamhmalRFY3liSGNucFBEcVFwWVBwUGxV?=
 =?utf-8?B?SWhzRFlNUi9meWdtbkJEZ3NBY1A3ZE9YdTk1cnh5OUZ1Kzk1WWxabENLb1Q5?=
 =?utf-8?B?T0FlUUY0NmM1cjFmM1BBQmxCUU9RaTVQYW41ZDVGSW1kZld1OUNpQXVjeFlI?=
 =?utf-8?B?U2VKTGRDZ2UycXlRVFNtSlIwVHY0ZFh2TGxybjVxRkFLdUdHUDFOQWtHNTA4?=
 =?utf-8?B?ZlMyNlJ4ekZTYUZ3V1FQaFY4T1pWOGxFUUFnWEVncTUvUEpIbHF5UGhpSC9H?=
 =?utf-8?B?M0FGK2FpeVBkbGZWSEVIY29VYzN6NXNNbkpBSkhpSncvWktCWDVrY3NFdVg5?=
 =?utf-8?B?c0lpeitwdmEvM2lpQmVPZFlDWVhwYWlGVDc0SldCN3Vja0ljcGdXOEt3ZXV2?=
 =?utf-8?B?WTdad1plMWR1aEhYdkF0aFlhK1huQ0I2bmlKblIvWFk3LzhEN3lCZFBORWY5?=
 =?utf-8?B?eVhFN3dGL2JETDNManNxVkxNcjh6K3dJZHlPcTg4dkVYdHRQeWRSVDJxUDdQ?=
 =?utf-8?B?ZjRiSUJsU0xuMlk1cjBFWk1OdWN2TmtSUFBuV3huVzdVNGdsTy9SdFhyV3Nw?=
 =?utf-8?B?QS9YajU2SkFueXBwVmJFK1pkMDNwcGFrNXRrRTA2aFhjZWJtTklqYnJISE81?=
 =?utf-8?B?TjdoVHFjdnFWNGg1Qk9XUWJEZ0RvQ3NIYmFabW8zZXo5VHRCRmFSVXhuK2pv?=
 =?utf-8?B?bkxJcTZWNGlIWlJLakRqMklEdU9tM0JwWkJSdGRFL1NSMDZpK3JlUURIaUZu?=
 =?utf-8?B?cS9OeTlBUktjanFINkVMUVdGMy8yRkFPbDEwRzlMNHFhWXpJWEFnNkd4bjlx?=
 =?utf-8?B?MWxadERveVdGMHlUQXVnY2s0djdYNjU5K2czZXA4aHRBWTRTUkZ6bUNrekwy?=
 =?utf-8?B?OHg5cVhMenl2Z3lPeFk3ajM1WDUva2RvVkQ3eUxTYWczbTU4T0NQdzU5cFRu?=
 =?utf-8?B?MjlyWjZDYU5uRkJQaFRUYjhEYlByVzRmd3R1VktZUk9MNEg2MlhsanRyM2JL?=
 =?utf-8?B?TkRsSGUyTFJWdGRucDYrckg5TlVFVHd4UzVjVG54STZCaXFSTzliWUx0S3RS?=
 =?utf-8?B?SjdndWl6VHhKUHh4Z3VZWlZtTUlSK0dXT0Nxd0RzaGRMODJCU3JWMWlBT2hN?=
 =?utf-8?B?TllQWDFYOVJyRkZmdkY4cXBIQmRhTmcrZWx0c1B6aFV2YWNBYTlNcUJwck5R?=
 =?utf-8?B?VC9aVEVSRU1oTVBhMFAyMUg3cHR5ZklhZ3FsYXdiakdYb205MVcwUFFmUXl3?=
 =?utf-8?B?QVVhTmZPOEQrWWZJYlVxMVl6WUdsZEl5cmhiWDlaRWZYWm44T2xDQ2pNNWFK?=
 =?utf-8?B?MjlVNENJTnJ5V0dvVENucUR6RG5mZ0tSR0ZmSEFtR0EvaFpVSUtuaVZRUjhk?=
 =?utf-8?B?cHlwT0MxRTJvb2dvNjVpSVNGVHhYeTVxL0RlNEJrSzFjRHdkTS9iQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6544794-4931-41f6-1cf9-08df50896c90
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8208.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:32:07.5870 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d56jsUu3NIuwGP0sOO3nw+1gC6ob5PAB02wblbmcLXnqh1x9cF2oNxR30l+1OZQhqfLFG6Y5bgZIKRwWfYQ/bw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB964154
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------7ECSLhKBrA02OQton45uUrMW
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/2/2026 5:49 PM, Christian König wrote:
> On 12/2/26 10:48, Jesse Zhang wrote:
>> From: Srinivasan Shanmugam<srinivasan.shanmugam@amd.com>
>>
>> Memory-fault notifications resolve fpriv through the PASID mapping.
>> Postclose currently destroys the event managers before the delayed
>> PASID free path clears that mapping.
> Yeah clear NAK, that explanation is not correct at all.
>
> The PASID is cleared as soon as the fpriv is destroyed, only the re-use is delayed.

Thanks, Christian. I checked the code again. 
|amdgpu_pasid_free_delayed()|clears the link to the closing file as soon 
as it starts. If GPU work is still pending, the driver keeps the PASID 
number reserved until that work finishes.

This patch clears the link earlier, before event cleanup. I checked that 
EVENTFD and WAIT_EVENT already handle notifications that arrive during 
cleanup, so I’ll drop this patch in the next revision.

Thanks,
Srini

>
> Regards,
> Christian.
--------------7ECSLhKBrA02OQton45uUrMW
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 12/2/2026 5:49 PM, Christian König
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:1bddf799-83f5-4752-9569-70ca2d8eacf5@amd.com">
      <pre wrap="" class="moz-quote-pre">On 12/2/26 10:48, Jesse Zhang wrote:
</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">From: Srinivasan Shanmugam <a class="moz-txt-link-rfc2396E" href="mailto:srinivasan.shanmugam@amd.com">&lt;srinivasan.shanmugam@amd.com&gt;</a>

Memory-fault notifications resolve fpriv through the PASID mapping.
Postclose currently destroys the event managers before the delayed
PASID free path clears that mapping.
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
Yeah clear NAK, that explanation is not correct at all.

The PASID is cleared as soon as the fpriv is destroyed, only the re-use is delayed.</pre>
    </blockquote>
    <p data-pm-slice="1 1 []"><span>Thanks, Christian. I checked the
        code again. </span><code dir="ltr"><span>amdgpu_pasid_free_delayed()</span></code><span>
        clears the link to the closing file as soon as it starts. If GPU
        work is still pending, the driver keeps the PASID number
        reserved until that work finishes.</span></p>
    <p><span>This patch clears the link earlier, before event cleanup. I
        checked that EVENTFD and WAIT_EVENT already handle notifications
        that arrive during cleanup, so I’ll drop this patch in the next
        revision.</span></p>
    <p>Thanks,<br>
      Srini</p>
    <blockquote type="cite" cite="mid:1bddf799-83f5-4752-9569-70ca2d8eacf5@amd.com">
      <pre wrap="" class="moz-quote-pre">

Regards,
Christian.</pre>
    </blockquote>
  </body>
</html>

--------------7ECSLhKBrA02OQton45uUrMW--
