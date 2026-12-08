Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E280A606A32D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 13:54:10 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C1C110FA80;
	Tue,  8 Dec 2026 13:54:08 +0000 (UTC)
X-Greylist: delayed 348 seconds by postgrey-1.36 at gabe;
 Tue, 08 Dec 2026 07:04:09 UTC
Received: from smtp.cecloud.com (sg-smtp01.cecloud.com [13.251.65.157])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17B2510F560;
 Tue,  8 Dec 2026 07:04:09 +0000 (UTC)
Received: from smtp.cecloud.com (unknown [103.166.174.66])
 by smtp.cecloud.com (Postfix) with ESMTP id BE1E9177;
 Tue,  8 Dec 2026 14:58:19 +0800 (CST)
Received: from localhost (localhost [127.0.0.1])
 by smtp.cecloud.com (Postfix) with ESMTP id 6D095900116;
 Tue,  8 Dec 2026 14:58:15 +0800 (CST)
X-MAIL-GRAY: 0
X-MAIL-DELIVERY: 1
X-SKE-CHECKED: 1
X-ABS-CHECKED: 1
X-ANTISPAM-LEVEL: 2
Received: from desktop-eliebag (unknown [39.156.73.11])
 by smtp.cecloud.com (postfix) whith ESMTP id
 P849909T281471161332080S1796713093097443_; 
 Tue, 08 Dec 2026 14:58:13 +0800 (CST)
X-IP-DOMAINF: 1
X-RL-SENDER: pengli01@cestc.cn
X-SENDER: pengli01@cestc.cn
X-LOGIN-NAME: pengli01@cestc.cn
X-FST-TO: austin.zheng@amd.com
X-RCPT-COUNT: 12
X-LOCAL-RCPT-COUNT: 1
X-MUTI-DOMAIN-COUNT: 0
X-SENDER-IP: 39.156.73.11
X-ATTACHMENT-NUM: 0
X-UNIQUE-TAG: <1316a6d05040a57ad180dd550de9f77e>
X-System-Flag: 0
Date: Tue, 8 Dec 2026 14:58:12 +0800
From: "Li Peng" <pengli01@cestc.cn>
To: austin.zheng <austin.zheng@amd.com>, jun.lei <jun.lei@amd.com>, 
 harry.wentland <harry.wentland@amd.com>, sunpeng.li <sunpeng.li@amd.com>, 
 alexander.deucher <alexander.deucher@amd.com>, 
 christian.koenig <christian.koenig@amd.com>, airlied <airlied@gmail.com>, 
 simona <simona@ffwll.ch>
Cc: siqueira <siqueira@igalia.com>, amd-gfx <amd-gfx@lists.freedesktop.org>, 
 dri-devel <dri-devel@lists.freedesktop.org>, pengli01 <pengli01@cestc.cn>
Subject: [PATCH] drm/amd/display: Drop unneeded semicolons
X-Priority: 3
X-GUID: 626E0B4E-69E3-4CFB-BE0A-0540A81B48CA
X-Has-Attach: no
X-Mailer: Foxmail 7.2.25.600[cn]
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Message-ID: <202612081458123176402@cestc.cn>
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: base64
X-Mailman-Approved-At: Tue, 08 Dec 2026 13:54:02 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MIME_BASE64_TEXT,SPF_HELO_NONE,SPF_PASS,
	TVD_SPACE_RATIO autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RHJvcCB1bm5lZWRlZCBzZW1pY29sb25zLgoKU2lnbmVkLW9mZi1ieTogTGkgUGVuZyA8cGVuZ2xp
MDFAY2VzdGMuY24+Ci0tLQogLi4uL2RtbDIxL3NyYy9kbWwyX2NvcmUvZG1sMl9jb3JlX2RjbjZf
ZnVuY3NfbW9kZV9zdXBwb3J0LmMgICB8IDQgKystLQogZHJpdmVycy9ncHUvZHJtL2FtZC9kaXNw
bGF5L2RtdWIvc3JjL2RtdWJfZGNuNjAuYyAgICAgICAgICAgICB8IDIgKy0KIDIgZmlsZXMgY2hh
bmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZl
cnMvZ3B1L2RybS9hbWQvZGlzcGxheS9kYy9kbWwyXzAvZG1sMjEvc3JjL2RtbDJfY29yZS9kbWwy
X2NvcmVfZGNuNl9mdW5jc19tb2RlX3N1cHBvcnQuYyBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvZGlz
cGxheS9kYy9kbWwyXzAvZG1sMjEvc3JjL2RtbDJfY29yZS9kbWwyX2NvcmVfZGNuNl9mdW5jc19t
b2RlX3N1cHBvcnQuYwppbmRleCA3MWQxNGZiOGM4MzAuLjVkZDIyMDAzZjE2NSAxMDA2NDQKLS0t
IGEvZHJpdmVycy9ncHUvZHJtL2FtZC9kaXNwbGF5L2RjL2RtbDJfMC9kbWwyMS9zcmMvZG1sMl9j
b3JlL2RtbDJfY29yZV9kY242X2Z1bmNzX21vZGVfc3VwcG9ydC5jCisrKyBiL2RyaXZlcnMvZ3B1
L2RybS9hbWQvZGlzcGxheS9kYy9kbWwyXzAvZG1sMjEvc3JjL2RtbDJfY29yZS9kbWwyX2NvcmVf
ZGNuNl9mdW5jc19tb2RlX3N1cHBvcnQuYwpAQCAtMzI4LDcgKzMyOCw3IEBAIHZvaWQgZGNuNl9t
c19jYWxjdWxhdGVfd3JpdGViYWNrX2JhbmR3aWR0aCgKICAgICAgICAgICAgICAgIH0KICAgICAg
ICB9CiAKLSAgICAgICBETUxfTE9HX0RFQlVHXzJEX0FSUkFZX0RPVUJMRShvdXRwdXRzLT5Xcml0
ZUJhbmR3aWR0aCwgZGlzcGxheV9jZmctPm51bV9wbGFuZXMsIERNTDJfTUFYX1dSSVRFQkFDSyk7
OworICAgICAgIERNTF9MT0dfREVCVUdfMkRfQVJSQVlfRE9VQkxFKG91dHB1dHMtPldyaXRlQmFu
ZHdpZHRoLCBkaXNwbGF5X2NmZy0+bnVtX3BsYW5lcywgRE1MMl9NQVhfV1JJVEVCQUNLKTsKICAg
ICAgICBETUxfTE9HX0ZVTkNfRVhJVCgpOwogfQogCkBAIC00MjU1LDcgKzQyNTUsNyBAQCBlbnVt
IGRtbDJfc3RhdHVzIGRtbDJfY29yZV9kY242X2Z1bmNzX3ZhbGlkYXRlX3NvbHV0aW9uKHN0cnVj
dCBkbWwyX2NvcmVfaW5zdGFuYwogICAgICAgIGVudW0gZG1sMl9zdGF0dXMgc3RhdHVzID0gRE1M
Ml9TVEFUVVNfT0s7CiAgICAgICAgc3RydWN0IGRtbDJfY29yZV9jYWxjdWxhdGVfbXNfY29udGV4
dCAqY2FsY19tc19jdHggPSAmY29yZS0+c2NyYXRjaC5tb2RlX3N1cHBvcnRfbG9jYWxzLmNhbGNf
bXNfY3R4OwogICAgICAgIHN0cnVjdCBkbWwyX2NhbGN1bGF0ZV9tY2FjaGVfYWxsb2NhdGlvbl9p
bl9vdXQgKmNhbGNfbWNhY2hlX2FsbG9jYXRpb25fcGFyYW1zID0KLSAgICAgICAgICAgICAgICAg
ICAgICAgJmNvcmUtPnNjcmF0Y2gubW9kZV9zdXBwb3J0X2xvY2Fscy5jYWxjX21jYWNoZV9hbGxv
Y2F0aW9uX3BhcmFtczs7CisgICAgICAgICAgICAgICAgICAgICAgICZjb3JlLT5zY3JhdGNoLm1v
ZGVfc3VwcG9ydF9sb2NhbHMuY2FsY19tY2FjaGVfYWxsb2NhdGlvbl9wYXJhbXM7CiAgICAgICAg
c3RydWN0IGRtbDJfY29yZV9pbnRlcm5hbF9kaXNwbGF5X21vZGVfbGliICptb2RlX2xpYiA9ICZj
b3JlLT5jbGVhbl9tZV91cC5tb2RlX2xpYjsKICAgICAgICB1bnNpZ25lZCBpbnQgaTsKIApkaWZm
IC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2FtZC9kaXNwbGF5L2RtdWIvc3JjL2RtdWJfZGNuNjAu
YyBiL2RyaXZlcnMvZ3B1L2RybS9hbWQvZGlzcGxheS9kbXViL3NyYy9kbXViX2RjbjYwLmMKaW5k
ZXggOGMzY2M1MWMwN2EzLi5iZTY2NmJkNjUxZDggMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvZ3B1L2Ry
bS9hbWQvZGlzcGxheS9kbXViL3NyYy9kbXViX2RjbjYwLmMKKysrIGIvZHJpdmVycy9ncHUvZHJt
L2FtZC9kaXNwbGF5L2RtdWIvc3JjL2RtdWJfZGNuNjAuYwpAQCAtMTAxLDcgKzEwMSw3IEBAIHZv
aWQgZG11Yl9kY242MF9yZXNldChzdHJ1Y3QgZG11Yl9zcnYgKmRtdWIpCiAgICAgICAgY29uc3Qg
dWludDMyX3QgdGltZW91dF91cyA9IDEgKiAxMDAwICogMTAwMDsgLy8xcwogICAgICAgIGNvbnN0
IHVpbnQzMl90IHBvbGxfZGVsYXlfdXMgPSAxOyAvLzF1cwogICAgICAgIHVpbnQzMl90IGkgPSAw
OwotICAgICAgIHVpbnQzMl90IGVuYWJsZWQsIGluX3Jlc2V0LCBzY3JhdGNoLCBwd2FpdF9tb2Rl
LCBvdXRzdGFuZGluZ19yZXE7OworICAgICAgIHVpbnQzMl90IGVuYWJsZWQsIGluX3Jlc2V0LCBz
Y3JhdGNoLCBwd2FpdF9tb2RlLCBvdXRzdGFuZGluZ19yZXE7CiAKICAgICAgICBSRUdfR0VUKERN
Q1VCX0NOVEwsCiAgICAgICAgICAgICAgICAgICAgICAgIERNQ1VCX0VOQUJMRSwgJmVuYWJsZWQp
OwotLSAKMi41My4wCgo=



