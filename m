Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F43606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Z2wuJsNn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F5071120A2;
	Wed,  2 Dec 2026 10:31:31 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39C571120A2;
 Wed,  2 Dec 2026 10:31:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796207481; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=aK17X7nYYedxyI61SPyZ6Q/M6P4ST526P4oaSaaHeMS36GCkoG7Gyy3nFeVsyWtrrCdkJ4NCnKbJDDUpypAo+l2kHIzwlhkoFiDpS8Y1VPB3vOs17Qk/0eAAcekO1chbCTCnCaYQJhrHBUo3aGWi5V6KPLH6PQ9gCyuOCAsYGQI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796207481;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=ni3c84wkbECNfPFkQkPIkJr8R60lHHSJcOqLSN57bj4=; 
 b=jOdx+Moefs8xK9VmDd/a6+lIVHa1ySC23hpppd2sZ3Q7kH8zGqKbfd3oJuC91JAcpRUyyZwdQ3XWTMAITCRMNGD9e6YuaU0nsoJFgrvyi/vWQuhVi6ga3gFd1RdDFK7WcmqXFbvlaiMcG82VdPtLr0RuJyGNWJlSSzfcCCQvi+k=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=robert.mader@collabora.com;
 dmarc=pass header.from=<robert.mader@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=Z2wuJsNnD102ITQUSPDkoENYqowzTnPcC9bMg1dF8RwFRlvji6fXNv7SoDSF4jbl+JIpMtpk6Tso+p7q8/yEmf30jlClQfXLl4Ci0XjtVrV5WzB6PNieKGY8JnlkchQQG66HKpxPkxCYeuuiKLBpjX5mIggRVEdsJGbbKZi5A8s=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=ni3c84wkbECNfPFkQkPIkJr8R60lHHSJcOqLSN57bj4=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796207479107306.34605039247424; 
 Wed, 2 Dec 2026 02:31:19 -0800 (PST)
Message-ID: <11d45e01-7aaa-4bd1-ae36-f3fd54947179@collabora.com>
Date: Wed, 2 Dec 2026 11:29:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] drm/colorop: Define Gamma 2.4 and 2.6 and its
 Inverse
To: Harry Wentland <harry.wentland@amd.com>, Dave Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261119195158.2546927-1-harry.wentland@amd.com>
 <20261119195158.2546927-2-harry.wentland@amd.com>
 <79058ca4-0778-44db-9635-f05e2196e86f@amd.com>
Content-Language: en-US, de-DE
From: Robert Mader <robert.mader@collabora.com>
In-Reply-To: <79058ca4-0778-44db-9635-f05e2196e86f@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harry,

On 30.11.26 22:16, Harry Wentland wrote:
> Dave, Simona, any objections to merging this via amd-staging-drm-next?

one minor concern: I hope to still submit the VKMS implementation for 
gamma 2.4. So I'd need the commit here if possible.

Regards,

Robert

>
> If not, could I get an ACK?
>
> Thanks,
> Harry
>
>
> On 11/19/26 14:51, Harry Wentland wrote:
>> Add new 1D curve colorop types for the Gamma 2.4 and Gamma 2.6 power
>> functions and their inverses.
>>
>> Signed-off-by: Harry Wentland <harry.wentland@amd.com>
>> ---
>>   drivers/gpu/drm/drm_colorop.c |  4 ++++
>>   include/drm/drm_colorop.h     | 39 +++++++++++++++++++++++++++++++++++
>>   2 files changed, 43 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/drm_colorop.c b/drivers/gpu/drm/drm_colorop.c
>> index 682fcc651525..d62153fd9c71 100644
>> --- a/drivers/gpu/drm/drm_colorop.c
>> +++ b/drivers/gpu/drm/drm_colorop.c
>> @@ -79,6 +79,10 @@ static const char * const colorop_curve_1d_type_names[] = {
>>   	[DRM_COLOROP_1D_CURVE_BT2020_OETF] = "BT.2020 OETF",
>>   	[DRM_COLOROP_1D_CURVE_GAMMA22] = "Gamma 2.2",
>>   	[DRM_COLOROP_1D_CURVE_GAMMA22_INV] = "Gamma 2.2 Inverse",
>> +	[DRM_COLOROP_1D_CURVE_GAMMA24] = "Gamma 2.4",
>> +	[DRM_COLOROP_1D_CURVE_GAMMA24_INV] = "Gamma 2.4 Inverse",
>> +	[DRM_COLOROP_1D_CURVE_GAMMA26] = "Gamma 2.6",
>> +	[DRM_COLOROP_1D_CURVE_GAMMA26_INV] = "Gamma 2.6 Inverse",
>>   };
>>   
>>   static const struct drm_prop_enum_list drm_colorop_lut1d_interpolation_list[] = {
>> diff --git a/include/drm/drm_colorop.h b/include/drm/drm_colorop.h
>> index 224fae40ed2b..5c4c763da83e 100644
>> --- a/include/drm/drm_colorop.h
>> +++ b/include/drm/drm_colorop.h
>> @@ -126,6 +126,45 @@ enum drm_colorop_curve_1d_type {
>>   	 * The inverse of &DRM_COLOROP_1D_CURVE_GAMMA22
>>   	 */
>>   	DRM_COLOROP_1D_CURVE_GAMMA22_INV,
>> +
>> +	/**
>> +	 * @DRM_COLOROP_1D_CURVE_GAMMA24:
>> +	 *
>> +	 * enum string "Gamma 2.4"
>> +	 *
>> +	 * A gamma 2.4 power function. This applies a power curve with
>> +	 * gamma value of 2.4 to the input values.
>> +	 */
>> +	DRM_COLOROP_1D_CURVE_GAMMA24,
>> +
>> +	/**
>> +	 * @DRM_COLOROP_1D_CURVE_GAMMA24_INV:
>> +	 *
>> +	 * enum string "Gamma 2.4 Inverse"
>> +	 *
>> +	 * The inverse of &DRM_COLOROP_1D_CURVE_GAMMA24
>> +	 */
>> +	DRM_COLOROP_1D_CURVE_GAMMA24_INV,
>> +
>> +	/**
>> +	 * @DRM_COLOROP_1D_CURVE_GAMMA26:
>> +	 *
>> +	 * enum string "Gamma 2.6"
>> +	 *
>> +	 * A gamma 2.6 power function. This applies a power curve with
>> +	 * gamma value of 2.6 to the input values.
>> +	 */
>> +	DRM_COLOROP_1D_CURVE_GAMMA26,
>> +
>> +	/**
>> +	 * @DRM_COLOROP_1D_CURVE_GAMMA26_INV:
>> +	 *
>> +	 * enum string "Gamma 2.6 Inverse"
>> +	 *
>> +	 * The inverse of &DRM_COLOROP_1D_CURVE_GAMMA26
>> +	 */
>> +	DRM_COLOROP_1D_CURVE_GAMMA26_INV,
>> +
>>   	/**
>>   	 * @DRM_COLOROP_1D_CURVE_COUNT:
>>   	 *

-- 
Robert Mader
Consultant Software Developer

Collabora Ltd.
Platinum Building, St John's Innovation Park, Cambridge CB4 0DS, UK
Registered in England & Wales, no. 5513718

