Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4CD60712F8
	for <ath11k@archiver.kernel.org>; Mon, 14 Dec 2026 14:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N8Ja77SD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eSsafBIV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=haTKiCYS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7zRKX4j9xYxx2f0XWKdl+mXnuHv6W/G6K9opqkVt4uQ=; b=N8Ja77SDoC62wq
	fyEeYJlv47SWX2wMqjnC+PG8iWnU4YFSR3txKVzK8FUHzIWPpP8y4EAbTkBH6I7i2sVS3/bc6zZ8s
	NIbPfCELESrIAJHhJXhBbbP8g+KFc/EK2qEYLKF6ujtoUsIyUT9AQ154vLk6/xqGlelqxtzWYYhjk
	S852xozDW/QF9XOMSOQ5Q5NRW0tMEF5ntrVU5VLZ4sRnkv2XaVUV3VTa7VOm+ULC1C1aQWMsZTrSK
	EVKpbyXlCOsnTwb1Ytd3Jh980rqx/pgjupi/geDXJ2TMVJ9bXZx4JGLWHANv4MUr5gbQAw1uzlgcs
	2mJfLWBGUPtA8dBcMsMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Mp-00000007syw-2FFr;
	Mon, 14 Dec 2026 14:49:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Mj-00000007svW-27rG
	for ath11k@lists.infradead.org;
	Mon, 14 Dec 2026 14:49:29 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkGu2063443
	for <ath11k@lists.infradead.org>; Mon, 14 Dec 2026 14:49:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7zRKX4j9xYxx2f0XWKdl+mXnuHv6W/G6K9opqkVt4uQ=; b=eSsafBIVcifRKhTS
	Bgk11BW9iIh/AiXhl95OaK4/594pX8Uo3U0hzCdV8Lq4J67VILOW0uSy9x+lJBjY
	XqfZgjNmzjYxxKvTSeazk95MzQc/MyVGOLgkY0wH2260El9zGW4zmvB+xiI3D+K6
	gLneEhQXUdcVf80mHhYDr4pNIpOT+j7471lRyF6mi+bN+wGpGXxD8Bhpj4EKPXIp
	3AZqfOCidRsWSBbN67UEGQVPVdy+mIQ6AwBWKmKSrX89l/Sj7AH7VkmmzB/354WK
	j/44v3a4/p6p+pqZ+pyuW715fCznvHHBQtljZa0DofqWssd3AUaph/BaNwQoXFxm
	YdnZyg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgxku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Mon, 14 Dec 2026 14:49:24 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so4019317c88.1
        for <ath11k@lists.infradead.org>; Mon, 14 Dec 2026 06:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259764; x=1797864564; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zRKX4j9xYxx2f0XWKdl+mXnuHv6W/G6K9opqkVt4uQ=;
        b=haTKiCYSagT4ukSfh6nkdP/ppP5sU20sHl9ZyLhNj5E0yNrXzAoDz3p2RW4wd636id
         vwqzWeQYtKqtbCIlCE1KOnuZPFPt/SEv2zJzDuhk7a8RuFcMT92wbWu4Rg+xvVEw1qvQ
         CUDnP997LdtYlz6f6SYvDYrHXnvLBuzJpxrP65MSYYOKQWISaiN8qAqF1CrVfQKe0yZH
         eSDheNCyyQcgdOla4M2LJrraI7S90lH9inDqFR44BciWBxR6vK8d8r5kvwGAHJOtziaH
         KcOIYgjOmOzOT7qBemaqb+1K7NS71w3tDcnUiPGgSNb/BVq8lPDHWRGP0+BJ8pzY5hXA
         EjZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259764; x=1797864564;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7zRKX4j9xYxx2f0XWKdl+mXnuHv6W/G6K9opqkVt4uQ=;
        b=hIPjP0hHl7hl6DYZGiuOXjAymc0r6OdVZzHjF2nx/gKfi1WI5adpa5bg7rkBQUTVL6
         wfRl/vm9ie1Ws4dllgBO28D4FlNCrB+Hb9TgF8vAJpJ94HGT20TCCsuy8IRzuXuR+iMr
         J9M27LQc81MB4U1ph2rWRVF7MfMp8wb74MtG9If/oEffYWr9hvHqdLN11D6UfW5ve5cs
         gLWPEMk2zoIFv1RsJ7bQopNDQ8JGNADNjKpWyJm0TMXKAMVvjQ2u50hG5ahNvpddbJ+c
         zLtdddAQxYEijtTp5C1GTY+EbKWwqRQPuvzMR2qkTbKgMAScPmyIYZcF+P0R5zpwTAE3
         bwDA==
X-Forwarded-Encrypted: i=1; AL+hErGz2Os+Z4Vlaux9zppBotF7t9+LNODxbMV4nJ04a9rhQjY7pvvbB9rRG9bD28ZtOvwqaCtOVWk=@lists.infradead.org
X-Gm-Message-State: APuU4Z+R1+wWr2lmS3UVbSq0QiQ5FFRzgdWHbdHqiNRf0nErzVYMFKrd
	QO6/ZsWioa28w02GM3ZoCGVpyS4NHeJvNjE0/nZ3xA4srQ5GFPyTyJMX2TPQKQl0MvlvwPPN9gi
	qz5Ikwssezn1/1KUbX5/m/GeoQwhV1NUcpGqcTaB2sXd9Jsa38o2hj4xN94ez/6Kd
X-Gm-Gg: AZFdTZeSj5x5QfqKpGF5ytnfUAkwguOu/AzzlZ2+TOFg83Exc22NrzNuQGK+bQDFU4E
	mw/1WgidFscLRVwNscid8SNCoNt6BPIvEQ9p+WuQ/UBzTKF8YwuDVgbmvh9/fa6g/JLOm0yCAKV
	jxur7lfI0cParLNE/IRjq60vs0wDHMq+qhRIzqC2I1O2mIXZXQakzvWI91mqkBDrwk6RzkslQSa
	vxLxrKWamtSqJth12oSQMI9qCL+4uY2TQKMvAHjA09R7Djo0wOUsn5d4uMTGngM+wj9x2x00BX3
	KKFDdrDwijSukyaPPcmNH11i02b0gU3hoQjmdQb9m4InDrF1fa1tDSKrg8eVifewdXje6ZUryFx
	Mh9WmBj1JdSm8BnT7QqBcA2KCoyeQWHjszlrp+GFdigh6u/ecEZA0jm2unK+CZKYbgkZN4ZSG1K
	PHAyYtQwoJA/7TjNNjkP987id6L7gUM8F9ap1AWg==
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b62529ea82mr4705035c88.16.1797259763912;
        Mon, 14 Dec 2026 06:49:23 -0800 (PST)
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b62529ea82mr4705017c88.16.1797259763402;
        Mon, 14 Dec 2026 06:49:23 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:22 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <20261104-db9e3c75b3-wifi-ath11k-1@mail.sdu.edu.cn>
References: <20261104-db9e3c75b3-wifi-ath11k-1@mail.sdu.edu.cn>
Subject: Re: [PATCH] wifi: ath11k: Fix potential SRNG configuration leak on
 init failure
Message-Id: <179725976255.517218.11273114095150815827.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:22 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: w8IlvPgpgHZV1H9fyIhXiPm73Z0S9qjC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX32ABgZItC8dz
 8jcEPElI0UTUMWGGGJ4ZJ6Ck6ysz11hYF7LzL7Bo3ZEKIebfHpgt9/sUhw0UpJN8xXcOp3V4N5x
 28Ul1TMQKXfocSDZCC4LDwP4RQAdVychXqPreLyq0PKl0uzyrokowZ1iAwSJAgL6hbjZ60PoFay
 T+8B/UP0LyTG9Yl1yNwi+Lol/L5kWgCKwEqTtKU+PPGVdkU6GLMH2akOHBshQolabuzdbO9jwga
 jbQ5/iMINWiIBRvj8/VsfAIJPLPuMG5YzIu1nsNP285IMkTqS5eKx4MQfxqVrtjtU04gFOFE+l/
 YUCgtNhESQ2/sFdLp2T/YczN/y9PIGLdulhWllPB4nDHlNjMTlmR/Gteiz/NQ0z7sQmI5b4AjrX
 mXYj8rKA4uRQ/Sq2PUwjzKlNXaJegew28zo9G2cU9rm/92D+qKvCyj6n39nK3IQwQ/mvoVgBCzx
 a02d7RA2yfnKBJT0C5A==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b2001f5 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=1y-X7YYiyRxnpW_vcDcA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: w8IlvPgpgHZV1H9fyIhXiPm73Z0S9qjC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX9Zy6EMhE948T
 lPW0uhupL3nLabl3GkK7AQ7dZf1juZ2ZmQLZ3v4bqXIlBhpkc5CzwC8S8ZML6F7ITH45fOdrbiA
 EXgrHwBnslgNikXEfKzXB/76mdxA4Ao=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_064925_568073_B029261D 
X-CRM114-Status: UNSURE (   8.13  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 04 Nov 2026 10:33:42 +0800, Guangshuo Li wrote:
> If either DMA pointer-buffer allocation fails after the SRNG
> configuration is copied, HAL initialization returns without freeing
> the copy. Its callers skip HAL deinitialization on this error.
> 
> Free the configuration on both allocation failure paths and clear
> its pointer before returning.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath11k: Fix potential SRNG configuration leak on init failure
      commit: 924f3233c5a57a9a951b160f8d98b8cca565de30

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


