Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C0C606A31F
	for <ath11k@archiver.kernel.org>; Tue, 29 Dec 2026 12:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ymCod/S0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7gN1Yfg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D7hRXCTjER/PgHz3+yJZCNV6YCptC7X4YYIel7lnNkk=; b=ymCod/S0QBgjrO
	vf+KKoMMnej+ILzMY7boRITzh6I8WuQciYDgCaD607K/ytiIQOskK08xE5SgtQTpMZ08PhxM4MRiU
	btFnMuk3+fablBiW1VQVSCtyoo5qmLCtCIWw/+2hMCWZwiDjwajHUGh9n9pOr5nPxwZVYXRKMOhdH
	76rAvU58RLpQ6HATtzxUCYY01uAu+xBAnyB6o7Pj/UAROocfs7RD930X6TxBuEEg3U2gAA1HfxmK0
	Qibwb0Ho5iKV/BnWS51n5Ig2Mq6eTD2F8uOF1WK0SNHULuonHCj61ngCQJBtkD64pQQ2mhE2xcSCx
	AxDQz4mTh9yP3XFSncRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVvD-00000003v2v-2WUY;
	Tue, 29 Dec 2026 12:03:19 +0000
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVvA-00000003v2Y-1bu7
	for ath11k@lists.infradead.org;
	Tue, 29 Dec 2026 12:03:17 +0000
Received: by mail-lj1-x235.google.com with SMTP id 38308e7fff4ca-3c33e7716b3so43659441fa.1
        for <ath11k@lists.infradead.org>; Tue, 29 Dec 2026 04:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545794; x=1799150594; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7hRXCTjER/PgHz3+yJZCNV6YCptC7X4YYIel7lnNkk=;
        b=x7gN1YfgfbnaPR+wYiSqTYqJHmc5iNt30tdiabn3YW+g/yCwgOx+S+CLSHw4PQZO5B
         n5ss0yds/9eNfY/wrjB1o/++SLbY2Cko79F0CHLc3yKMT06wQhSaubA/JnXp2h5myC75
         qszl4nP6k4U2oHEUlCrMbemX52UyT5QEAeZqHV2F2vJrZMyr/MSX60pbpIOyvIpSGLKb
         6v6CsOJ1CKhox0NeBM3+gC9flIOCpDvkkOHRs2VPEys1z58nzke65BsQVdyHbI2b9OYE
         +IGUZPsw+mLgNlZXghH8kEppdvmgNLrrRIB2POmaA82SAlJGJbxDEE1LY52bRc8szIzB
         kUJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545794; x=1799150594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7hRXCTjER/PgHz3+yJZCNV6YCptC7X4YYIel7lnNkk=;
        b=rT4s7F7bVWP6kevOU0onkHV/YtEXpjj3c5d7A9bxYw/GRVziTqi+GBK7eNkBIpQxpu
         /xq+8YHTq4hfK/kyGFOurpO4GY41iMFEP791qQLvnLDoRAJ0U4YWXEGqXVmNeTlWKj/d
         rYKfY694XOTq3QGIlmB2Cw8k9pHVT7T1UlZ3uXZd+4paUCU19HDng2roBPwZB8mPpygm
         h5RrDZV25tTlTyYe06VpyUuFmOeoYf2XKLVSKAzYDt33ECAGSSdDRtnHDZBZ2IpbyZkP
         OeBjWj/Dzdetdjpqcz77anxiL2GqMca6xgLtK8RU4uzyld/i8cl8cAyzdo4pBar0AUxL
         k4PA==
X-Forwarded-Encrypted: i=1; AL+hErGrbMGiVEt/Sslm306rIlhHPHt3G33zRr2e7w06BBLsIlIf2DkThRjQHk0ej+i8imEKrhisg2E=@lists.infradead.org
X-Gm-Message-State: AB4q+uEmFZpyp5n9q02od9fpidCuI98ZvYCEvWZKwQPgHvxXLnc4jXK6
	rdVZyEpnLuDiXA2v5SH5VbU3ZezJqY9gIHWA6U5Kh0Ykg6pwXcDIFI8ZDwGc/NjAqYBcxQ==
X-Gm-Gg: AZFdTZfu34XGbaF6Niszw8WDbH5w8B2Mkt0Y5EqJ393YAYumxR5newuXoheVaYJfdS3
	KKLxSbSg8NnVKlMFU4ruGNkRTS/0k+UvPgbbYd0/CASkBZmp/lyLgS8byln/JflMfsi3bOka+qX
	Ef0w6npJ4cxC+wF1vs/ZQwI7KUER+YLM4Ws/sEuLFEJjSS259ywA7I3VnoHlOqv+HeC/SweZxGq
	owb9R3YZVDUBdXFYUMTIU1NEkr+VKcZtOfhjyJIwNukZf9XA7IhP9xNw/hXWeog3dE/aIs7e07B
	jyZg/Ze3SphF4HJK71XE7zUfe+IYoG/ofXaXrg/RwnDAnI3D/DIjh76SuUtpcjn+ADlow0l/MhS
	QLLU1rSVhHC9cMhLA45yBIwsx8OaoCFTIxHPXkeToTFIetOMsPSqmn5a98r536lFuw5i2AwYWVL
	KZ0RJKRrDxWdKYrwIO6T7I6k4rFDHBL+OKCGenr49Veh+PezcoIiHQF84BCHNrMNtgtnxtRZ/wm
	RIxPm0tqnhwFnpsGwyU+WJAP5VtTHrisOv5sFiG41WAV6YOc+/zwtzunM9sXPXJ6Wu6otvKj+re
	tT4YXMFDnJvFr1C5db8Ged5k64KzTR6RxdGi8V1MH18qgNzYCYrTcoWP3+2ek/E5D+bU/K3cTKB
	zPE05LzDKcA==
X-Received: by 2002:a2e:be09:0:b0:3b5:24b7:28ec with SMTP id 38308e7fff4ca-3c2519f4247mr42427981fa.1.1798545793534;
        Tue, 29 Dec 2026 04:03:13 -0800 (PST)
Received: from [192.168.1.68] (host-93-124-126-216.dsl.sura.ru. [93.124.126.216])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3e2csm33377141fa.29.2026.12.29.04.03.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:03:12 -0800 (PST)
Message-ID: <03ce69c8-352e-4229-a91f-db11b8fab6dc@gmail.com>
Date: Tue, 29 Dec 2026 15:03:11 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
To: pietro.terrizzi@suse.com, ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>
References: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?B?0JzQsNC60YHQuNC8?= <detopuse@gmail.com>
In-Reply-To: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_040316_431202_4107A610 
X-CRM114-Status: UNSURE (   4.42  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

 >   ath11k_pci 0000:02:00.0: failed to power up mhi: -110

I can confirm the same failure on an HONOR BMH-WDX9 running Arch Linux
with a Qualcomm QCNFA765 (17cb:1103, subsystem 105b:e0cc), WCN6855 hw2.1.

Wi-Fi kept working after upgrading linux-firmware-atheros from
20261124-1 to 20261224-1. It first failed on resume from s2idle
on 7.3.6-zen1-1-zen. The same MHI timeout then occurred at boot
on both 7.3.11-zen1-2-zen and 6.18.71-2-lts.

Downgrading only linux-firmware-atheros to 20261124-1 and rebooting
was not enough. After a full shutdown and power-on, Wi-Fi worked
again on 7.3.11-zen1-2-zen. The kernel log confirms that firmware
3.6510.41 loaded successfully.

Thanks!


