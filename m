Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00CE3606A320
	for <ath11k@archiver.kernel.org>; Thu, 17 Dec 2026 01:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K2bZNiSG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=URemRla9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZeFoqGT2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:
	Subject:Cc:To:From:Date:Message-ID:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7wxelVMl752CyDEbfTTQP09isWu18Ee2i/fxglo8ixs=; b=K2bZNiSGSMiEsFN8MoL7knDR69
	k31cR34jw0KSC3Lj1UrCzwI88BM7cuRLAGQtAL8OC93oZhrGM+Vy0bkSeT5WOb0dKAk1tsrQQ13pr
	l98dKznMHYfIWJqfdtmECDFwHDqtgyEqswJ4EEPXyvpyMj3yDRL976fdQVj6fitJ7gptF2SewsxK4
	EvWKgt/foh3QLcd4ZTrV6sBa/i9W7k7sELdEHjc28jBe/4XcOpyvvhywETy/fYhROnlow3zz4kBW5
	4Z7hTtvue6lhiFn2BWvCt3vE5Urzmp132U6opABH9JFEMpLQNAJamFpR6u7zauULbJS3CbnlzHSgx
	y+cWcpdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0bh-0000000FVmb-1Oe7;
	Thu, 17 Dec 2026 01:48:33 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0be-0000000FVmA-0PvS
	for ath11k@lists.infradead.org;
	Thu, 17 Dec 2026 01:48:31 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNtxEa3670683
	for <ath11k@lists.infradead.org>; Thu, 17 Dec 2026 01:48:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=7wxelVMl752CyDEbfTTQP09isWu18Ee2i/fxglo8ixs=; b=UR
	emRla9gf94JWayUnegebjdtAHFpwS8N900iw91fCfQC09vqfvJJdeYTfTbH9MMur
	C0UlFRcvGf5HuaRnsyNNAsNhoB2qPkUEvoCu09qtX3k1QtvOIgmu2femytvV203c
	b/Au7DxyodTHu7Eo92Ip8ywux+ssQbUCUM2pgrmwsPWv7i2WmJtsOcl3kvSGnJFJ
	8O4sLmXRNhx24y9XpIKMgBupQTfeh/O0hIBba2K97TCaVIZ1h0MLwhXKTL2yxhnx
	OXgUfm+v9wrYQD+KjbbilBm4EFMejeddZMP49cq/1wHBAgIHIFHUz70nmneTgfJB
	mIHVDtSlFTBG5F9oJnJg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn194e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Thu, 17 Dec 2026 01:48:29 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04053e460so2143875ad.2
        for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 17:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797472108; x=1798076908; darn=lists.infradead.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7wxelVMl752CyDEbfTTQP09isWu18Ee2i/fxglo8ixs=;
        b=ZeFoqGT2/lZEjT8OB0CSJJqTauF1kJ8KHg+FBqEYaDqLjdtIKn7wq5ejyWpZxA7CE7
         gO8IEgzmDkKAEGAgUi4j6dFBn0ceEgMOI2q7gqi49v8Bqr7fglsQCm45bLyBgWLWnQLZ
         GfmpXrhyPmH3Yd2Xha3LQbWbjz45rS7DM1y5hnGSm0Efc+KWtA5mOinBgSMmoHSNb7mC
         OXZ8J2ub3tQybXweLXO7asXAS0oa9p0ycYOPLvZHiKJy9IhHlH5L2+WfBCBQ0Y9eX/TM
         j06NcaZciY6YYTiAoV0zfhbB7JlhLyJAGXyqwyhGi0C5nwcpFwVZ+tvCGMWnbiBT7K5I
         nBFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472108; x=1798076908;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wxelVMl752CyDEbfTTQP09isWu18Ee2i/fxglo8ixs=;
        b=kc6MXQOei97T0vVQJVENNYz9L22WCCl2KjaaCYTNPjqB3VstrVpbJEHL88A9R4QE6I
         2ePmBX3tyklamYPgjg4KGnkTzEnahaibjR6q2E1rDg74D/SPmOj/75/SDM5phxAOfBUj
         nNADoqx/n/qwnTbkx0dNeOoj2F1ijB2pj4Ddp1wx1NTEDeFGjd+u78bpcYV4aHodn4MF
         wfUoaWPHojIkXZ/qJ1IwEUCJ/76MmeVOGDSoxn2zN2bwjZz27k2dnHSetmVibICEVMwG
         bIBuvXGnQ1CSjbwXFQQ0r8vBPeR4v9cvpUEKwmjjw/YdeUbxMVse5ky1Z2MeuPF6hPTK
         fy4A==
X-Forwarded-Encrypted: i=1; AL+hErHvvHwebXSUvSKgjr9Zd3lE0B2uAc5vKdpUsiMxbFbwBdfYahzIg78bECdMF1Vbv+Yz15LQOpE=@lists.infradead.org
X-Gm-Message-State: AB4q+uEBc6NZAGITf/AHlkkuzzeRcnwoAfMRTEMnBaYxl40ff9zBRA7H
	V/tVd0YLkHdcOuLh+qGt8s13R4s/M26JOVKIX5Lfe2vZm+sQ3N4NVvx2/bjJabj8DeyiB19o02i
	HjtqeU+mkaSz++YBDsBhVw4uFoEsuqiy8n/1dXVVBtxAY1GfuNpFHuMxPbCnYLchTOqoiAdeD
X-Gm-Gg: AZFdTZdDdLjYdyJIHU1HpnPwQ48+3tAIVj3D22VpbzPrt2OFY8TFfDuYp3vWBMLiPDV
	LjGT+VrVpgwMWMtOwq6V0c55xY/EiT0unvL8varE+dAlza3qRo03P/Fb/ld0+61heJbml+Ttv6h
	1PckNXY2RUlaaTK2b++e2i2ZvleliNjc7UOBndAFhbRh8gK5o88ryo7TiRrbWY2G3LU/IMH2WYB
	yny5ixguZ32gzH8jfI5h2zWKYy6nWT81j3oYU1JuGy6WAQyelNnwX2VQQ1/yfsFxT0+5LdBMJ5U
	blSs+O8FhAqn13M3jhuKqV1cVzjSSIKm2RVgAZWpqL748cdFiTfON4ocxyGr2EGyVRq1MnOUoHd
	3ZCcrvDT+c690XadtRJqmgLGab7rXNIzUtCHH/UNvVeTJ2A==
X-Received: by 2002:a17:902:cf42:b0:2e6:913:57ed with SMTP id d9443c01a7336-2f548b6bf78mr3290625ad.14.1797472108233;
        Wed, 16 Dec 2026 17:48:28 -0800 (PST)
X-Received: by 2002:a17:902:cf42:b0:2e6:913:57ed with SMTP id d9443c01a7336-2f548b6bf78mr3290375ad.14.1797472107642;
        Wed, 16 Dec 2026 17:48:27 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f525716aa9sm30856645ad.40.2026.12.16.17.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:48:27 -0800 (PST)
Message-ID: <6b233f6b.b9256225.2bf41c.7ccf@mx.google.com>
Date: Wed, 16 Dec 2026 17:48:27 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/7] wifi: cfg80211: gate DFS multi-channel combinations
 by opt-in
In-Reply-To: <06f3c89779ba647d1d2f5e7c3a0e0c74b70a884a.camel@sipsolutions.net>
References: <06f3c89779ba647d1d2f5e7c3a0e0c74b70a884a.camel@sipsolutions.net>
X-Proofpoint-ORIG-GUID: lOmVgK9pxm6bDAi1sbX8dxmamvHrUSkv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNiBTYWx0ZWRfXy6v/nDiOeBSu
 fjJErB4OHwFqo7kxIb7bIoGUwr3mIOI80CEHxvCsOLzwaOjNG4UgpEqQ22dNm7Xvrdid9xKBPny
 CrEinEdPTCYQ60/MItVBhbkrAXHvnLYrEnwMW2w4WjIK9Amgz2crLq0Z/HiXHF7/tgIsd4r8g1M
 DL3k4va9k1XoZnDOJlBbCItDtzR6B6QmRAiJDjh/x5G+PJ+yHqkxJUpzcZSWP9LVjCL0g9tXYXD
 SaXIrTIdH19lcM7FE7zIK9ua3jkkzqMnOm4km/YCHfQg90AmIQAtA0soeu/1EERF1tQm8t1sEsW
 dAA+XXhoQIwUWnbVfjJTemN8eB7TIBWb4JEy0AIqvBCNd9Q1VLg+LD3ZJicoLFeaVwzB9Xrl+lh
 FscKuji911Cn3k/mN1nNrVcx4I/3QbyeiHzrxxObDBqJDM76q7QktswS38De1MtjbiW6qwQ6q8X
 dKuDbbKznYu028EKwzw==
X-Proofpoint-GUID: lOmVgK9pxm6bDAi1sbX8dxmamvHrUSkv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNiBTYWx0ZWRfX2opZGuh9x4qb
 C/aOna81ezDxiVRgg2H00saFEqM5g8cBIwI9OPa7UxFiURtj5EnF0O3tQwmel91ENrgGUstOXLO
 Vmd14Twzf+gcyMx6l9IHJRkk3d9i/CA=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b233f6d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=stkexhm8AAAA:8
 a=-qxZyfxt1s8mqnJsOpQA:9 a=GvdueXVYPmCkWapjIL-Q:22 a=pIW3pCRaVxJDc-hWtpF8:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_174830_158114_546FB6FF 
X-CRM114-Status: GOOD (  14.80  )
X-Spam-Score: -2.8 (--)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>


On 2026-12-16T10:43:09+00:00, Johannes Berg <johannes@sipsolutions.net> wrote:
> On Wed, 2026-12-16 at 13:27 +0800, Hangtian Zhu wrote:
> > wiphy_verify_iface_combinations() unconditionally rejects combinations
> > that advertise radar_detect_widths with num_different_channels > 1,
> > even when a driver intentionally supports multi-channel operation
> > involving DFS (for example, DFS + non-DFS AP). This blocks
> > registration of such valid combinations.
> > 
>
> You make that sound like it should be obviously ("valid combinations")
> but I don't think it is.
>
> Cf ETSI EN 301 893 V2.2.1:
>
> 4.2.6.2.4 In-service monitoring
> 4.2.6.2.4.1 Definition
> In-service monitoring is the process by which an RLAN device monitors
> each operating channel for the presence of
> radar signals.
> 4.2.6.2.4.2 Limits
> In-service monitoring shall be used to monitor each operating channel.
> In-service monitoring shall start immediately after the RLAN device has
> started transmissions on a channel.
> During in-service monitoring, the RLAN device shall be capable of
> detecting any of the radar test signals that fall
> within the ranges given by table D.4 with a level above the radar
> detection threshold defined in table D.2.
> The RLAN device shall conform to the minimum detection probability
> associated with a given radar test signal as
> defined in table D.5.
>
> johannes
Thanks, "valid combinations" was too strong, and I will revise that wording.

The intended configuration has one channel requiring DFS and another
non-DFS channel; this is not intended to relax radar-detection requirements.
Clause 5.4.8.2.1.5(b) allows simultaneous transmissions on other operating
channels during the in-service monitoring test, but the applicable
radar-detection requirements still need to be met.

We will share radar-detection performance test results for this concurrent
configuration to address your concern.


