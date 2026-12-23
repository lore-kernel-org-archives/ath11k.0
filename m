Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831C5606A681
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jbWg7nb4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EKaW/nJR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EF3jlIJb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cI+13ap5b2VWdCSaJbWKhA+JqIs72B0yFUfmUGCezMU=; b=jbWg7nb44Ac6mW
	tTzgxV+UkKzyS4FfSBQf9mA58S0dbtowxglgfewNyBMDIKVomM0koMJzxB882PKfLMzAwEzVOl+3m
	RQgPDcHBaPOI03g6X+PLzrbkgajwVju2T/hGippnHhqZygPmH/qKcmT9oV8ZGSKTWDQXdI5OrEYsm
	ZbvGopNpLjliPUVEQWOVK1Pv9SdLYAeQzBdfAhk/gTVx3zug37YhXryut1+iiywvBtNoZZynbq8Ds
	qGNCTovwKkHQO6itOTzL7zIpQGz1DhQMO6YrUbKvFpbkA6ClquN3Mtmw6tXvm40yfK3Qh6ogK5ROz
	VkZviduDcIpHVhHwn5Dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDD5-0000000CBFW-3ayN;
	Wed, 23 Dec 2026 03:40:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDAF-0000000C9Tz-3mh2
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:37:21 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0kJmk4056420
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 03:37:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cI+13ap5b2VWdCSaJbWKhA+JqIs72B0yFUfmUGCezMU=; b=EKaW/nJRGb9WkcpX
	1nwGAD2bkwA0ORNAd0G0EgtXszI6TzdWTfKr1mtW8TmnZtHdYdfUnd8c0xM7BgE8
	5BFCmgnbBE/eY88mDa1b0e7x72w75LsgV90+gnWlkCLmnnS7kkrujl7XTv/0J6KY
	kEmrlWlF9M4N2IvvCrG4zB+ih+WYoJM/Y+eWJKCsFQNRNBA2TfT2T45RSqppFk1E
	eh6FafP7nd4f4fjwv605gbl6Av9GZRGPQmFTKDQX6wNXQoB8iqY3t5PMNLLyQL35
	TM0BcYowZqPGLRedif1d3N14upymGaq6D4eUENMhjnDnfId3M+V0QK6lbf+56SGr
	5xpKtw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30b1r2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 03:37:18 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f586c53ab6so16486205ad.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797997038; x=1798601838; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cI+13ap5b2VWdCSaJbWKhA+JqIs72B0yFUfmUGCezMU=;
        b=EF3jlIJb+IoBwCa4CYnzStXZlp4hrbBqqoOarDtWwzoWkn5fWLwyCRWOpJfuRs38Sj
         FGsVRkpDUtoD38jJZfrlycMLAUvVIQpIxHfWyJM6A2v+CWXDAhtx5/63SHY/xS1I1D1j
         KMMO9Xb6GGz3iNdKZAVOKySpUdjHhCOlKbBdWnX3cM5dUHd/kvlyC5nL8QaS3yHjv5kD
         FYN/HZibIk5paZ1YKYWwzs9CXjItt3/z0VsFe2ufztDZAUZa7bL/9dQY2EQKGu1tV4XT
         RkAVdztYQJL5W5taynzR4AnmKMP4iRyN+qgrxPJ7xY317zC+du905TVrsrWs0BesIHC9
         Es1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997038; x=1798601838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cI+13ap5b2VWdCSaJbWKhA+JqIs72B0yFUfmUGCezMU=;
        b=A6V+9GST6oJHKZBd3tS0YvlmnfAmJQClC0eb5VnK1gE4zGEtQQFIu6AAP7xlem5a9v
         BFIStBdEedMDOKhrzMji7/m+hsZhc9JpnssmlEwt5u1sIGD1RxhS0Pr95JJ57n4qUS3R
         C1lqPDcIy5Ihvy/sgvICFDDGoTBzY409WxIIRgJ0umFIRkDthZPTpgHkGnG+AfwZLlTk
         ZmsJ3UUXkAfB+NcePN91g5jAC2PUBllg5PIxY79IF/h23OUjeYf84JgqoVF9svEPPwzG
         Y4V8435l2rsQuk9UqNXwC2jNT07lD6axRG7xNMi4jN5aM71UNtGpgdaI4gScgYNo+QIE
         ELJA==
X-Forwarded-Encrypted: i=1; AL+hErHnyJlMyVkzsSbkGYvBxzGtsKqbcSJhylVLCVea20aQ7+aeYcuW4kfUW54JtbI2A/qQ//gfZ1A=@lists.infradead.org
X-Gm-Message-State: AB4q+uFC3JhAfCHIXQoiN6iVL+6ZplvQgfGYRFR2CJqmcvpN1yTZkEJy
	mR2rKsK08w2WotVd2TBPH4ZTR6Hosz8pIlSOcSGLRz4X7pV/XJV//gEPmLbbpLxk9jH2cCKSm3g
	LGWaV0CfAuou4ljEUXiAz+XdJHSyJlZLhtHFRrEisFm0rLbfdLyJmb/LFb3TNpi/CxchVKnho
X-Gm-Gg: AZFdTZd8Ffcm0ZjYlMSpMIsPbLm+5cvS7wwfUXeKydPoQ6PdsorPtFDOj1IvevEbCFs
	t5VGl2Ef2LckpRBjr6QByWKpekAlGMOGpaPq0TepVQKnPKdUHgY3Fa30BpU/GwDatT7iDDf4hd7
	JZLP2OC8djsbyjzxgt69WtZ9ypAJcV/wjFILSJ6LO3WdfZlQMM7RtJJa2SPyS/NgRBIPmnrzii9
	RE/dMtpbi1DbUy3i/iUp8mH1iTwzpcE2jcoTpF+NcnsCylgiDDSV4QRXeN5Nu+nET+aZ2DtgEZC
	EhNospmoYhb6ypkHjFmq9NbHhymMOGAYMKZOWgMksx3sWPvT26iFW6qloZ3wON3RqFCIM1BgFbW
	/tnRlkvHYQuOE4pnA5jma/lhRe1EatvJmLGi+gk/4AKXYPg3pIhBycUg7hvInctx4nR55lZL4LJ
	Rv6KL+hkZN
X-Received: by 2002:a17:903:298b:b0:2f7:2ea6:e6f2 with SMTP id d9443c01a7336-2f77215df75mr37418215ad.54.1797997037686;
        Tue, 22 Dec 2026 19:37:17 -0800 (PST)
X-Received: by 2002:a17:903:298b:b0:2f7:2ea6:e6f2 with SMTP id d9443c01a7336-2f77215df75mr37418035ad.54.1797997037173;
        Tue, 22 Dec 2026 19:37:17 -0800 (PST)
Received: from [10.231.194.116] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm9472999b3a.46.2026.12.22.19.37.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 19:37:16 -0800 (PST)
Message-ID: <b09cf5be-97eb-4832-991d-d0e86b015967@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:37:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath11k: support system suspend on WCN6750
To: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org
References: <20261208-wcn6750-suspend-pub-v1-1-79920c899cc8@oss.qualcomm.com>
 <6dbcece8-6711-4833-a36e-d85e5ba1d763@gmail.com>
Content-Language: en-US
From: "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>
In-Reply-To: <6dbcece8-6711-4833-a36e-d85e5ba1d763@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: IiQwDlTE17i4BWH4sAbNwnI-QJARDVg6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxMiBTYWx0ZWRfXzEY5RVDmze+6
 ZgWnOYUK7ark9jr1LiWle3XKHm3mnpu42RpgjMpRB2FSCdsmjvjSQ1v7ClRTr6IRW4+QuFUdB78
 LELsmB1D7hE2KqFvs+Nq3nB8H9RYKA0=
X-Proofpoint-GUID: IiQwDlTE17i4BWH4sAbNwnI-QJARDVg6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxMiBTYWx0ZWRfX27eRSvWJICpi
 26DZTCnAFf9ob+0QFn/UWIgOHotspMlFVFKPsGm1FRHhMSi8/fLelWzcUFFYaOoR+KLCLyTmy1d
 b89lwTvR65W7XaDFRegHy0ESC5akk/VODSwxc1THESWnMRKLjJO+ZWxURp+EVRUZX10phXAWhiF
 cG+iXyBmtd/4zOgUzKKDwqaShLr4BQnKUo0DLdauXPXp67iAkihkbdYuIvQS1EFRfGb78cBXrpD
 TIRgpKDaWMmaZ5UbRog/wn372fwxQw22QUQaatNb6mqoptwrJKo7uwVUHPSyRDH08f54N/7uXYJ
 IC+SClKQxzOSjt8I2IkoOZs13Or7G3ZNjhynGabvMYgTSUe6L7hmSM3YF7EGbTYVLBz+8lSyiBd
 u7B6MvlDapZ6LiqwEcTgpiBYqfurP0VJ303bsUDjvyicazVpAUHElVu6dNvyd+MrTsaI1E/1kIQ
 ukgVZsA/YNJAhmOJxvA==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b41ee cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=IfFHt39B-Ddz4BnCfmUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230012
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_193719_952866_9E692983 
X-CRM114-Status: GOOD (  22.38  )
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/23/2026 3:01 AM, Andrei-Lucian Bogza wrote:
> I tried this on a Motorola Edge 50 Pro (SM7550, WCN6750 hw1.0) and
> resume fails here. The base is v7.4-rc5 plus SM7550 support that is not
> upstream yet, so the wifi node and its "wlan-smp2p-out" smem state come
> from my own board file and may be part of the problem.
> 
> Firmware is WLAN.MSL.3.0-00417-QCAMSLSWPLZ-1.55783.10.

Your fw not from linux-firmware? Do you try 
https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tree/ath11k/WCN6750/hw1.0/qcm6490?h=main 
?

> 
> Without the patch, s2idle (rtcwake -m freeze -s 25) suspends and
> resumes, and the station reassociates afterwards.

Was supports_suspend enabled in this test? Did you verify that WPSS 
actually entered suspend?

> 
> With the patch, associated to an AP, two runs out of two:
> 
>    ath11k 17110040.wifi: PM: dpm_run_callback(): platform_pm_resume returns -110
>    ath11k 17110040.wifi: PM: failed to resume: error -110
>    qcom_q6v5_pas 8a00000.remoteproc: fatal error received: cmnos_assert.c:400:Asserted in htc.c:_HTC_PipeSendMsg:1544
>    remoteproc remoteproc2: crash detected in wpss: type fatal error
>    ath11k 17110040.wifi: failed to enable dynamic bw: -11
>    ieee80211 phy1: PM: dpm_run_callback(): wiphy_resume [cfg80211] returns -11
>    ath11k 17110040.wifi: failed to send htt version request message: -110
>    ath11k 17110040.wifi: failed to start core: -110
>    qcom_q6v5_pas 8a00000.remoteproc: fatal error received: ceosal.c:684:Error Fatal called
>    ath11k 17110040.wifi: failed to reconfigure driver on crash recovery
>    Unable to handle kernel paging request at virtual address ffffffc0831c5090
>    Workqueue: ath11k_wq ath11k_core_restart [ath11k]
>    pc : ath11k_hal_srng_access_begin+0x8/0x48 [ath11k]
>    lr : ath11k_ce_tx_process_cb+0x74/0x1d0 [ath11k]
>    Call trace:
>     ath11k_hal_srng_access_begin+0x8/0x48 [ath11k] (P)
>     ath11k_ce_cleanup_pipes+0xec/0x118 [ath11k]
>     ath11k_core_restart+0x64/0x174 [ath11k]
> 
> With ath11k debug on, the suspend side is fine: WoW is enabled and the
> last message before sleep is "ahb device suspended". On resume the
> power save exit is sent and nothing comes back:
> 
>    ath11k 17110040.wifi: timed out while waiting for wow wakeup completion
>    ath11k 17110040.wifi: failed to resume hif during resume: -110
> 
> and the firmware asserts 0.2 s after that.
> 
> I think the difference is in the SMP2P entries. The vendor device tree
> for this SoC (crow-cnss.dtsi) gives icnss2 three outbound entries on
> the WPSS edge, not one: "wlan", "wlan_soc_wake" (with an inbound entry
> for the ack) and "wlan_ep_power_save". My board file only has "wlan",
> like sc7280. In an earlier experiment on this phone, with the other two
> entries added to the DT and only supports_suspend set, the same WoW
> suspend and resume worked and WPSS power collapsed for the whole
> suspend. But with those entries present, data traffic stalled on most
> boots, I assume because the firmware then expects the host to vote on
> the EP link state (the ICNSS_PCI_EP_POWER_SAVE_ENTER/EXIT messages)
> around register writes, which ath11k does not do.
> 
> So on WLAN.MSL.3.0 this seems to need more than the "wlan" entry. Is
> that expected, and is the EP power save handshake something ath11k
> should implement for this firmware? I can test patches or collect
> other logs.
> 
> The oops after the failed recovery is probably a separate, existing
> problem.


