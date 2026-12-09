Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21B1606A31D
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 07:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y/knipto;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5iFykXf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WFbsxkMV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:
	Subject:Cc:To:From:Date:Message-ID:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qyT0xR9qSS2xJoA06ZhaFXSsTNdXqcHbHlgvpGSshXo=; b=Y/kniptoisv38cNM5HFqqW34UM
	VToBlatteGUSQysp3t4bvW/a4c+i/3esqr016SVXgFE72K+XAaFWSgwSKkgH/JcIwSLWuHBNTAJNK
	i+lPHTdi6XQGNMeUgnlZsInxiIcpAWlNW7+jUa82oXrgOPHKMxsn/ZDjrrzk5YOtSfm9B1xpkuk/O
	iaSegFCrmqQRa00lDL1Knf13J3XAjwYgsdoLB3mFcD0NmHCcuxgXNoahM/2Fto/auONP/Vg/0ptm/
	Kdyxg7NdWe01hYVLJdtKlwV3BXDpZu2qh+ms/nyTW1c4zNInZlIwhk8BPP2EJmOlWYEhLGwxeX2Gj
	SlcPL+/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCYw-0000000B9pn-31m2;
	Wed, 09 Dec 2026 07:58:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCYk-0000000B9pM-17vI
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 07:58:05 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a9Tj502616
	for <ath11k@lists.infradead.org>; Wed, 9 Dec 2026 07:57:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=qyT0xR9qSS2xJoA06ZhaFXSsTNdXqcHbHlgvpGSshXo=; b=O5
	iFykXfCmPGiab3AngoAzTmc8Nnu7LE9KeNzCpW3IF9qE95OANyJvsBFsd0ycp18n
	nJM/oiM3NBwNaz/uxlD/4B982kXxlXNKtXM9NbZT3KHaPr9CmXopjqTHyakZf3lk
	gVQHMUWbUFb/cjXu7VCaolX3wAa7EUFKCBaikEji46QUhQjtSBfGL5L/AzfNOfW/
	IsBFGhOBuD7X+0QtdgXH2RYCgV4J6kb4RVo4qKJrxfGcWNDRK3A+ZT/BjbOI9PEy
	UunZfW1GKFtpcEZejM/QkwgkdngySR+109PCw50dTUoedHzso7HI0cqZykJdaUMC
	bk205j7Or+lhypE+r8sg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtms578-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 09 Dec 2026 07:57:53 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce138b2a7c7so373177a12.2
        for <ath11k@lists.infradead.org>; Tue, 08 Dec 2026 23:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803073; x=1797407873; darn=lists.infradead.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qyT0xR9qSS2xJoA06ZhaFXSsTNdXqcHbHlgvpGSshXo=;
        b=WFbsxkMV9N4733cDz6JdSqk9IXcu7mx2BwzVO3vHTtIT+G0YYcqOI5ej4ZQAoq+5PP
         Z9T7RP1P1T6tGHHvJxAHM6ssg3kGcrtppxUYEP8oBnIC+/jtMYychwiLwK6JJekEt/p4
         tOn09DH5bhbGLlrcFvTtPAbZMjf81+6LODdg3OX3eTorte3MxFprkMhesFR88MswCAf5
         ETLpdigWEh6SQt7cWhSl+qFZt1qEgKf0Nk+j3cDI1I9NKFXCrCCFJLv8nMPh88dxpzqO
         xlmEqrDWbkq0gWL47LbTvyVnZMQ9K9geg7IT/GUB5Fk1aqZZttwss9Q2BGEVeYgymXsq
         y0ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803073; x=1797407873;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyT0xR9qSS2xJoA06ZhaFXSsTNdXqcHbHlgvpGSshXo=;
        b=pmA4egZHzaOmTEG1WgPhMExwaEy1+ZTFS/90WB0t27NxuR8IEoJelKB/Y0HocoscXD
         k/FiUH3to7sHyK4ryJ3yKsa8f9nJSCsAtGto7MRLaiWoX3KvGkVtbyuPxk+j0qf036NU
         dmnjIh/fay/XYDfUDGiieZbetnypBPimFj+GaRC1Td6xIMZDXxhM2zrvwzxUFaGkgR1L
         ESeazsbE4cukip4pArNvFB6FEXCP4zvuu9Yhc76SAQjfidQvss/F0gkE4RXZzK9rhFk9
         3B1zFx73cqx3F+XVkw6O+z6Q9BeHbHvz6e8z+4JHSIYbIuZ3pzbpW7MdoyYK/h2BszOh
         Clxg==
X-Forwarded-Encrypted: i=1; AL+hErFLX0LdzhU7R7D7iZAFRfirSnRdeaYFcmHAE63eicn6lCJM/vExb+yuBn1BC7VfJjIMHNgx3a4=@lists.infradead.org
X-Gm-Message-State: AB4q+uG2AiuCRqU6gu56rv0trDg/+b6sDmMPuB4UVhmztyTNxXj6ksB1
	pke1JWAhlf/jWyowQr6m/PpLxIPKQn2JL12eDIUxbBkPZ7AC6mEFOrw6ziDxNm7AyVeNm7coxoI
	s2uyWAHBj9HJy+Bixgb1EGdbJuYPV0Bl2hWxULrji+jy/3nzsH9fXOYJI5vnnDR0h
X-Gm-Gg: AZFdTZfG9/Ct/o8lsr1w4L9eR2OEc2UPnsxRtXWXGKmqWdaY0fdP26H8aE2N0WEjxth
	SOa7wsR7Qd77J4L2JOXDxBCUjZrJj1nAtDULV410sUfTMr+OdwLvm+4LSFmbdqWUSMRCdJ0TYoq
	d257btfP6uBi00jqaH4ubEJuwGEnHfE5LaajGZz51aV5LJtBV0jFvwWRFghHsersaKPFT8mQtP+
	GLGh12PiVIMz43C+nYKEKZw/waW8ZegH/UUa30CPEP//4FK7bZVllKR1aSF8DIR0lPLJsFzsw6t
	HmqAJxqAzhKzaNlWCxZCjOu82SzVVKChUAQfP73qquTQuu1QF6X6ksJvqJN4wfE9aYkgGAmg0QA
	0eRKL2osEjCii31nGn1kuODHLlViB5R3fLGA=
X-Received: by 2002:a17:902:c946:b0:2e9:4175:3065 with SMTP id d9443c01a7336-2f42c348f3amr23104955ad.4.1796803072743;
        Tue, 08 Dec 2026 23:57:52 -0800 (PST)
X-Received: by 2002:a17:902:c946:b0:2e9:4175:3065 with SMTP id d9443c01a7336-2f42c348f3amr23104765ad.4.1796803072149;
        Tue, 08 Dec 2026 23:57:52 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm10865775ad.30.2026.12.08.23.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:57:51 -0800 (PST)
Message-ID: <6b1909ff.1f44ca38.52a88.0e3e@mx.google.com>
Date: Tue, 08 Dec 2026 23:57:51 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: baochen.qiang@oss.qualcomm.com
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org
Subject: Re: [PATCH ath-next 3/3] wifi: ath11k: apply regd synchronously and
 send channel list directly
In-Reply-To: <20261209-ath11k-sync-regd-v1-3-c453e7e7bda4@oss.qualcomm.com>
References: <20261209-ath11k-sync-regd-v1-3-c453e7e7bda4@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b190a01 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=BVzMcxKhgLSKOTo5WVAA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: OzOZfOCmyrmeGTPZ3d-TPnsBNrPeHVUP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX5mxzgVnU2b1+
 JgDEc0N/LZBms4uiNGs3uxHUt3elAOwy9LucH/zXgDkLVFi+FCrA3NADG0nviG/43oh8/gudnbr
 +xYP6y/YdjlE9hVeRWUcifTEo2C1b/0=
X-Proofpoint-GUID: OzOZfOCmyrmeGTPZ3d-TPnsBNrPeHVUP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX3K3sBBZ5SdVq
 uMH1azEVO7Aik/OLvem7k1jpyjRwuW5AMdK2SHlqnvFFfvmSeVDiHQefnJZ7Zp3cQ+jReON3zMr
 t5CB02d0/9jfnKMrCvMLJZIrJQ7M1Jc3utS0robPUYiIlL3wE5mHZ7BxI6g6EmFl/e9HzHqgB6k
 zv61pWlcRseHfc1mfmkOfU+aemAZ8K1p11cYh0SPQh1namLOt8UA8zyczOEpyBn0yrZyCpmB4am
 N4ePMDus1xpGYhA32cioNxcdFhZo7RDdJNmRUNb949sJ1ix6d65Ogb0yrXS0t9jnmLrWOPIBkke
 CsgSFopoWwOnFZ5B9AjhKt9f0ZFI6wg0L7Txdqy0ljI1swELc+Rdaf/fBBg2Ib5Ss8TfTMs6CgY
 2/YQnwQJE1poszfo5CkA1gF9fn4MQwXAyInsylwELzHeBK1OHagPouh67zoUDkqvfZlcx5NRLlk
 x7CeKRd8t/RW0p0IbVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1011
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_235756_235193_73CCA185 
X-CRM114-Status: UNSURE (   9.36  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>


On 2026-12-09T01:57:06+00:00, Baochen Qiang <baochen.qiang@oss.qualcomm.com> wrote:
> diff --git a/drivers/net/wireless/ath/ath12k/reg.c b/drivers/net/wireless/ath/ath12k/reg.c
> index ac6051549268..0667fad4bb54 100644
> --- a/drivers/net/wireless/ath/ath12k/reg.c
> +++ b/drivers/net/wireless/ath/ath12k/reg.c
hi Baochen, is this intentionally?
> @@ -3,7 +3,6 @@
>   * Copyright (c) 2018-2021 The Linux Foundation. All rights reserved.
>   * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>   */
> -#include <linux/rtnetlink.h>
>  #include "core.h"
>  #include "debug.h"
>  #include "mac.h"
>
> -- 
> 2.25.1


