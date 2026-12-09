Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FF2606A31D
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 08:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YAE57gME;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JADWMjsh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YijNdQvk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ypGCQ9aa1InSPOrseWnm9VNdxYCrZxLtteh5K+NGAAs=; b=YAE57gMEib02KJ
	mTMcyLCDbQOEwJcww659AvPxzAADxTPkHaSKuD+t57aSqK0y1jAAm/sF5o/aaOU2RHzYL0yTl1OXM
	feHYKeBidV3GVsQuCrdVdvs57BJk1kVDCLqWxFdLl4mDR6JiPS0J0N9w71FKwx/x4EDCktQob2r9c
	ABqoX64k3J1nYgsheVdUgZ5853IQ96d6t6uABenlcBpNDpOuQhUzxWGj5dPc+mRDP7NrTKSpKhVzq
	tOVEWF4ftcRr4PgXUI2SBOpFfIG86w/MG/GDi3YlW/7v2mqx/uQs89Sk10Gy3tDEc+Uty9JTlmPpv
	4MgaNRYi2+SZKtdHktlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCpj-0000000BCBA-06QP;
	Wed, 09 Dec 2026 08:15:27 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCpM-0000000BC6L-2ZV9
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 08:15:05 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aSVh1111147
	for <ath11k@lists.infradead.org>; Wed, 9 Dec 2026 08:15:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ypGCQ9aa1InSPOrseWnm9VNdxYCrZxLtteh5K+NGAAs=; b=JADWMjshk09RaB/n
	xZ93ph77P81ea+8x9XHwKLZAXsK4r/QoBq4o6HbwhUIoY4qrSroV097eOwcWmOhH
	A//9cL4BhoVWKIFjmp8A/LhAhKUGQsIeomNHCeuWkfR3QCWtVmn8Yr7sKjo8yzcr
	siXVxxx7St1bL8MC4paMo53C9wFEAZ8SbULMl7B0jHM3KvvE/abflLf0DVTLmI0e
	fdapjlgQlzsn7a4SfXPFfj4mJZ5uAlg+G/RN1GmwJQOii9b1Exaoqw6EeaUJLZnt
	cLz9MU81mjA+MZXXZaJiXNDq4CNvAeSqPESFjGBfP5tL5r0f6d7XVT/7N29pCtFX
	MHXvgw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1ajyb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 09 Dec 2026 08:15:02 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f9631cso9829245ad.1
        for <ath11k@lists.infradead.org>; Wed, 09 Dec 2026 00:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796804102; x=1797408902; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ypGCQ9aa1InSPOrseWnm9VNdxYCrZxLtteh5K+NGAAs=;
        b=YijNdQvkxqfUBnUuWo/AnhVQQyVUPZ/F7rgrURbSGrwI7+8MIDyIll0qFVicCUtv59
         e32+av8udc3+JsCfpE7H1i8iRM4PHMIyHivTTyl1SVPsUqHPBXfHzURRlIuylMgf+Xw6
         abluK/lDpXAGT67QMURHU/p3iQ4u2waxducBHulz/UWH+ZKV5u4KeGzsI9sjpwr8VeXT
         TOZdGdqPMhrgIcUv2aTD1YYx6HdYECgx+b15EyioMOnoUORcwY4gH9y1gFVCoT425S6u
         nGlJNHYIZxJGzrL9PQ2qAEqK8cqYzuxy+raCL9+ros16Hhr1LkiXtlzkvgna40r7Jr0R
         2Gjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804102; x=1797408902;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypGCQ9aa1InSPOrseWnm9VNdxYCrZxLtteh5K+NGAAs=;
        b=wuCd0uGuUr9S/XzLMjNue2/hXb5fshHsH0XIYTyp2EOzQ/gEr8CBGY8Krdcf7xOuee
         h5wTqP7X5nRX+XKZNt5gKMpMafd6rmw94cptFKQ5yepClqGwwL+/8BhR8rkA9SzUEZDL
         h/psexoDD4LbFxGBCRlJrENwQtNGNclxQcp0zESsubXQkC3BGAIw62V1pyWoX9qSDVlg
         xqnTrxQ7hHlb/8xlO+N5/KygK6uEY7QjKpu5427FtGDqkpn+SowAgNiTJwwz6Ti05tYU
         Xja4Z0NuzHknswiC0m8hvAYOQqk2694IbO9E+9U2GjhDnfIptvpgOnCBQlqnYf7i+qR1
         TjPQ==
X-Forwarded-Encrypted: i=1; AL+hErHO3y9K1cq1uhvAt2xJYpiPQkl2gPEa6oyXpp2OYt/vVt5oM/5KLR2sxBa+lAQV0kHT7K1Bp0g=@lists.infradead.org
X-Gm-Message-State: AB4q+uGteeaIXt+09Bje613wxRK1wQ1zdO+gCVCJqBjbiSZyrWnEjb0D
	D/lYtn5wgiKmcYclzMRPVgOPZ7omfZd9MnucbwW9rZjY8bSBeeHzOiSw6OrlD93v83r9VToXyKI
	eW+oSCaLpcs1sd6mkYOHCvZbPa4W2ztkYAXEgmAgaFn5o/zLSoTNxithmgcy45bgi
X-Gm-Gg: AZFdTZdZTKidcMsmKMl6OO3+DsDHzvcupD5Ut17p7G7sCgUuk/Y9yAtVmKhg7wI6ZEU
	IMxT3vVjWsPIR/5HueR+C1iPzc0mYeA2FtYe9WREvN9KJPv8Cm8/d3LNbeA83fqm3gAALF+mIyi
	xGrb6VPJ2VD2dRhqhOpbc82ialZMzPDnjDXnGKXXW0AM9c4XGK+3J/DCRdqVXPWTUbyUcvstnFN
	xpehW48wtaK+TsTXajQPq6c284vjitHYDyGc9kO59Qe+ruqgcbIWOJLSO1UiYzhmdnFYqtC89c+
	ezkha8kFn96DIWkRMmqPgvRuxwvHa14GTrAUrgqR7l8fHWf0WcfmQ8tvfwG/U6K9bPxm8lR0dS8
	mstydcHHhzkdW5kcYetakasmJAJiyZkZDW3xfKMKbTU3D9wk5AQyuptoN29FGy/J0Ti3MdJt6sd
	wFU4doIWiWGltzWlbSPA1kdMmZHU6MkeqSN0l5bZZOGJI=
X-Received: by 2002:a17:903:22c4:b0:2ed:472:b9d6 with SMTP id d9443c01a7336-2f42c34b5a6mr21694675ad.2.1796804101710;
        Wed, 09 Dec 2026 00:15:01 -0800 (PST)
X-Received: by 2002:a17:903:22c4:b0:2ed:472:b9d6 with SMTP id d9443c01a7336-2f42c34b5a6mr21694525ad.2.1796804101242;
        Wed, 09 Dec 2026 00:15:01 -0800 (PST)
Received: from [10.133.33.54] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6b08sm11044645ad.64.2026.12.09.00.14.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:15:00 -0800 (PST)
Message-ID: <fc6b6edf-e29b-4fd7-b781-ceed61a38bf2@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:14:57 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next 3/3] wifi: ath11k: apply regd synchronously and
 send channel list directly
To: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org
References: <20261209-ath11k-sync-regd-v1-3-c453e7e7bda4@oss.qualcomm.com>
 <6b1909ff.1f44ca38.52a88.0e3e@mx.google.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <6b1909ff.1f44ca38.52a88.0e3e@mx.google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: uZTP-2iJguS6meqQnRz3X7qFfZiNyXnJ
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b190e06 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=byaT7E3P1y_U7q3BDlUA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX+/gKsqN7jbw0
 IMuC3TwFntYQPtxZZUwwq0YmEY8yAGfRFu+CNxKvw5DGpNyv/xQfV3+TgdWDyanm2Jd7J5uROr+
 S0xJ9xT9PQW5bXoBZPx7JdW18U2C3bazzPPJuqloqLUygZ5SGAJkR7sjouHJBIEOHQRfooyciRg
 +mEbjF5NjcTTup9+6VzFG1tgOMFyp3paz/hoY7Lpmafd516Qy5ZmkE+lMi3EaIg1q3UWlRTKATq
 AjZ6jEfIIh0kCg1lI4Rtzs372gAImpBLxDRYx+xbD5q6IVaNxbkk0TEpJQ+SSsOZ56jlVQuy62T
 FWCoImJUwtB7vCr7vsy08iMjHbn8LiBC4tw9GKiktfTNEbVmerWxLo91/nRzbx/SCidKmPHeIyZ
 kGxeEC2+l74jgJGJVXGm/JcqTGlv2coicT7ieZoQTh+ykAZZcRnFuQnbd6NhVBImsXJKwbtTYt7
 vVh8kRxJac61+hqWQkg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfXymPjzI63UcfZ
 qEqCYQ6XZNaekryfV7/BigQAxLgDqIm2/nrLepk1JD+JPCAfsiluLl9XRHRPyM1CT8/K/Ilk0EW
 IQSvbrWvoGVdNXtJLg1DaiANndkAZ2c=
X-Proofpoint-GUID: uZTP-2iJguS6meqQnRz3X7qFfZiNyXnJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_001504_796251_E5894DE5 
X-CRM114-Status: UNSURE (   9.34  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/2026 3:57 PM, Hangtian Zhu wrote:
> On 2026-12-09T01:57:06+00:00, Baochen Qiang <baochen.qiang@oss.qualcomm.com> wrote:
>> diff --git a/drivers/net/wireless/ath/ath12k/reg.c b/drivers/net/wireless/ath/ath12k/reg.c
>> index ac6051549268..0667fad4bb54 100644
>> --- a/drivers/net/wireless/ath/ath12k/reg.c
>> +++ b/drivers/net/wireless/ath/ath12k/reg.c
> hi Baochen, is this intentionally?

good catch! The change was intended for ath11k/reg.c however I chose the wrong file :(.
Will fix it.

>> @@ -3,7 +3,6 @@
>>   * Copyright (c) 2018-2021 The Linux Foundation. All rights reserved.
>>   * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>>   */
>> -#include <linux/rtnetlink.h>
>>  #include "core.h"
>>  #include "debug.h"
>>  #include "mac.h"
>>
>> -- 
>> 2.25.1
> 


