Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7603E606A321
	for <ath11k@archiver.kernel.org>; Wed, 16 Dec 2026 10:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z7YtfcqS;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KYZrBXY2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fn63Zeic
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ICVfitPgMCdfKx353IP0ioRLa/9feesPsp7o0zwqi0M=; b=z7YtfcqSPCkUqh
	qyzKTPGV8dUhTOSSJ8S0V2oCt7rgddYM7mlp/k5cBJ6uuphA8QXf+zE/7qX0mOePrTPFI9jCN1AjZ
	78UmnK0k3w/RUc0JM9WzV9Ha1ygkM9OsfXSwDApQjCJrDOz1FQtk0Fd4lC35yEJguJTFJLvAFnXpA
	NyH06e10prXR0UNGS7ZBM/i8Sgd3zXfN4H4jeTEDv3FqZhPSncZZBv/FcMAROi3okoDKT6Kz7LCnS
	+5gigAIT5FBL0Uwp3yOoQhmkrZpoFyhhp2dtkNSZTP7o/siIC7BJ8+3EWmrVnHX+Iu0o8+nYX3tn7
	3hVh9nOKqSfJWwCnevCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmVy-0000000DSPN-3GGU;
	Wed, 16 Dec 2026 10:45:42 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmVv-0000000DSP1-3eg3
	for ath11k@lists.infradead.org;
	Wed, 16 Dec 2026 10:45:40 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BBhA1861048
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 10:45:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ICVfitPgMCdfKx353IP0ioRLa/9feesPsp7o0zwqi0M=; b=KYZrBXY2KD2RgwO0
	65NDxM70qEDWw5Wyf7R604T/7a582HY1MQgcH/ofrk+CuKUlmH/E1j9TA0ycr6b/
	JF1BnfwsyWpqGGBdm3atRvpsUTJdveFUfT3u37yX1uEL6ZgjW34Dsx4wT0dHuEh+
	NH7dSzeK/kL64fbgxdVE3H2hGe7u9fpxXN3TjCT4xyQJuLqslvO9j8rhG8C4uEhD
	rIBZHJ0UTCVEz98Mf1vYmv8S5u6U2ZyBwDTyALLU/+y5m6aLh/CwlxC2muFggp9m
	W/v6siQCDXSQqYLVxU62/OHcxZetWBQx+VWAREJa9LELNQoNpzaVV3neuQ8fW7gP
	1etUng==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53arm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 10:45:39 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3cce972adso2456390b3a.0
        for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 02:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797417938; x=1798022738; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ICVfitPgMCdfKx353IP0ioRLa/9feesPsp7o0zwqi0M=;
        b=fn63Zeice19r6RgRmC/FjkDbC9t6jfsSxm00bTG/x4OAcijTtRr47NSwVisxefg7Q2
         M7EzmJN76uYVI46p59cu24/l932OsGCfsYGhj9J8zS68x2H6WNESEl6+mAwRTZEFvK3/
         bStxRj0XNCFa7/mt3wZchRDvja7wbwNtIOxGS0PPx5Gec8T8xLgZApttlwAkJEoTAtVv
         n8nRBXwJ+Ncmkj8s7gNYvyrPTkzdtu0wH5qwLgPaBoKzEVUKwRFGrpqKhcl6xic3hKUU
         ThgW6SRLD2IFWdS0NV1zlzOx7ae2Ihi/NaJ88+f16R2uZW7B49JwPjxnc+RoVN3WnA9y
         D5cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417938; x=1798022738;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICVfitPgMCdfKx353IP0ioRLa/9feesPsp7o0zwqi0M=;
        b=PuujrmcAWjmwUY2fsP7JDLr/a+xQ4OUrdnKIWMm+RHd30CwDkGS00CXOxJy3zGiUEV
         cfjNQYLxnp+72PzSNzaTwth/njpheAowlddnLqNtaMo1T/K3J/xYDmbbTZXS3qGrEKJC
         ++99ofD97Bs81iQZv+NKkw47ZShCC5WgYJxi+l7G0k0O6KbFRKkQvw/FCr2a3LBTmIW/
         vrzozoLk7yq6cgZyIM5ELmNkv2EajH0Iq/EtIVXzs7rRyrbbZwSMbcEqAiEMCGo0aF/c
         iMRrK4kJeqnYeBrptDHDAEFWFIXJhDvuSICufsKQgSve/ECKlrgdvdygXHripehLOppM
         SZRw==
X-Forwarded-Encrypted: i=1; AL+hErFDHQRoHQ9Ema5DYD182YXmOAGMnroJspFoe7uyPdzLHaswCD3dm6AJFFMMZG0vgIs0OpukXJU=@lists.infradead.org
X-Gm-Message-State: AB4q+uHBk4qRXrPwxR8evBBagrjJusDqYJNW2ijGm6ecdq3K1l7FvnOG
	gYLC2XlZNDNIezErebasSmRIFtXqQ3sXrTZW6MaUbx/jzKKRm4Jo59Yr2RCHef0e4ckNim/F4/j
	jfA2OCGnEwsAow8D1hhODN/6+cSS8fO356cH+RB+MeCmZgLlAWyNuuYm491a3l1Su
X-Gm-Gg: AZFdTZckOFShZYbV7oV1jvhUOEFPvmALZ5WFi0IHse3TmEyDPBRAwBjxgSlDyh7nK2r
	v8TlZc5JSx3UChNSIg3lA2a/7qx0oBnezdcJS+s5Nya7uHQLQMMbGloTfzKIuF5IFO1Rr/appJq
	lDPdlTKkbxg0VqrA1qULaVpNrolqY+2Dks5ysyS41yUNyCnW5QPYidYk9SaFeIxbHeIDfRXZgp6
	nwdXl2uUscuG/zjoN+y1NMdj8peOnapnn7a3l9+eSsGDdGQPBe/QMwbUzgnu9LOoXyUY08ZP0Ot
	KSrFdHwBTJ/tZ3A5RPklKRU8flWEdACrol8C4ukI977ycfpvtm6TIfkA4N3nj/bdbp3wYNwQ1Sd
	XBpM/Nc8X14tvhIVHl/HI/4xxjf3k3nNBlozAA0LFIDno0izOrZc5enAIzPMjybccHk/Ey5Irpk
	cKzWki1pQxZ+6O8uc=
X-Received: by 2002:a17:90b:52c3:b0:3b9:4990:587 with SMTP id 98e67ed59e1d1-3b94ca0b1d5mr1404729a91.66.1797417938376;
        Wed, 16 Dec 2026 02:45:38 -0800 (PST)
X-Received: by 2002:a17:90b:52c3:b0:3b9:4990:587 with SMTP id 98e67ed59e1d1-3b94ca0b1d5mr1404713a91.66.1797417937662;
        Wed, 16 Dec 2026 02:45:37 -0800 (PST)
Received: from [10.239.104.253] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm853515a91.12.2026.12.16.02.45.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:45:37 -0800 (PST)
Message-ID: <2daafb27-3b3d-4fec-9ddd-7881bb705be8@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:45:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-current] wifi: ath11k: fix mon_reap_timer
 setup/teardown mismatch
To: Gaole Zhang <gaole.zhang@oss.qualcomm.com>, ath11k@lists.infradead.org,
        linux-wireless@vger.kernel.org, jeff.johnson@oss.qualcomm.com,
        vasanthakumar.thiagarajan@oss.qualcomm.com,
        rameshkumar.sundaram@oss.qualcomm.com
Cc: gaolez@qti.qualcomm.com, miaoqing.pan@oss.qualcomm.com,
        hangtian.zhu@oss.qualcomm.com
References: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7FD4xybSih0_NiKM5pEckCIoRYHJxo7S
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX9AQDlxYojD6V
 r4xYlbiJmjgr4QGBIlrO6/egO84QHMedUL0svwHtZ71bYFspR6WbbcOW/Mq3D/FsSY0VipMjZ/F
 /qQRC4EulbXgMQr3hYUaFrYlkv/ji8I=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b226bd3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=b3mHnLxli88V-SqsUroA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX+fv5QYuw/B8J
 GTD/oS2PbBlXxDKnplEqPUYahys4VO6+kLEWV6OgXYV6fg2/CfqMw90yvPSk/gz+mcZ0sSVYVZ/
 2rMhBIS9NhDwcHtaIKsEU7Cme+bxazSeRjMxxNYtT2g97u7m3ITGCDib7mg0hwWKJtSq35TuMo/
 3c14UvQnRDQwiEeiWZ5nufeHLOCbi/lpFSDtOPSZp6gTJbqW0vn+PYwLRDYSV6ODm8NBhnMBZox
 hnb/WfRpNV1SzkfyBGexiixQJYE0TWx12mrSOxo8hXFUJUdRH5J2puFCIDrtLhws955Bj6M+afw
 eMl+fNwre3hvHpeAuFfnPf0Cd9ex6NXpvhsxEMqyAR+AWeRkZYN8CXZ2ypiNfc+hN7dc4tRhD3w
 6Ecv3071Q+dY1Ra/eq80cT6If98iul3WNyuurCb41Cbx7/e+9h1bzQGP3NtKhJk4pW4bezvRvNQ
 9gnRNE0BzS5B18Zlg0w==
X-Proofpoint-ORIG-GUID: 7FD4xybSih0_NiKM5pEckCIoRYHJxo7S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_024539_915825_FBF9A78A 
X-CRM114-Status: GOOD (  13.21  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 5:38 PM, Gaole Zhang wrote:
> From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
> 
> ath11k_dp_pdev_free() unconditionally deletes ab->mon_reap_timer, but
> the timer is initialized from ath11k_dp_rx_pdev_srng_alloc() only for the
> !rxdma1_enable path. On hardware where rxdma1_enable is true, pdev
> allocation can complete without initializing the timer. Driver removal
> then calls timer_delete_sync() on the uninitialized timer.
> 
> The same lifetime mismatch can also be hit during ath11k_dp_pdev_alloc()
> error unwinding if RX pdev allocation fails before the timer setup.
> 
> mon_reap_timer is only needed by chips with rxdma1_enable=false. Move its
> initialization to ath11k_dp_pdev_alloc(), before any RX pdev allocation
> can fail, and guard it with the rxdma1_enable check. Apply the same check
> in ath11k_dp_pdev_free() and in ath11k_dp_rx_pktlog_start()/stop(), which
> also access the timer, so the timer is only set up, armed and deleted on
> chips that actually use it.
> 
> Tested-on: WCN6750 hw1.0 AHB WLAN.MSL.2.0.c2-00204-QCAMSLSWPLZ-1
> 
> Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
> Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
> Signed-off-by: Gaole Zhang <gaole.zhang@oss.qualcomm.com>

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>


