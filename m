Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF073606A31F
	for <ath11k@archiver.kernel.org>; Tue, 29 Dec 2026 04:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xG/kWi4/;
	dkim=pass (2048-bit key, unprotected) header.d=heerink.com header.i=@heerink.com header.a=rsa-sha256 header.s=fm1 header.b=MW2FClD2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=K9W2SgbU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KQObetxpL7m2ma5tGCIFbbqZCaln1z7zKcqbTYY4xYc=; b=xG/kWi4/D4ID8a
	7ZYg1wzSp9e9aw6ytpV46vqlYsG95whSOjEhLspYT7LU5vcPMNQr9sU3QAAoi99vlzQWJUF0x39oP
	xQidWv52A6fFlI6yUylMQrAE63uazfDh0WwSXtypLAcVUfqFQRI9TGHtE1SaVleIkX84Zrd/GFv/4
	ti3DGMsF/fqja3t8F46XBvYTDeAD9A+cE9aeCJ+kRVNUstWWnbiM9O3IdErl7mekxMWHu5CyTqkQ4
	K4wWpjNNy2z1I5MxBqEIA9anrb5+gO9+sf73PDLlYEv3huBddDDSDtjGArO55txaavRlMGe4ogTpU
	9skZ6QLypOzEAYoziIHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOS9-00000003Nf0-3PmA;
	Tue, 29 Dec 2026 04:04:49 +0000
Received: from fhigh-b3-smtp.messagingengine.com ([202.12.124.154])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOS6-00000003NdI-0rld
	for ath11k@lists.infradead.org;
	Tue, 29 Dec 2026 04:04:47 +0000
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 5FBB77A0181
	for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 23:04:44 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-01.internal (MEProxy); Mon, 28 Dec 2026 23:04:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=heerink.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798517082;
	 x=1798603482; bh=KQObetxpL7m2ma5tGCIFbbqZCaln1z7zKcqbTYY4xYc=; b=
	MW2FClD21gTVkE6RUE5XM84idz7+OaSxzOqSWJ3T6k3VGI/IfDPfBuuSM8F3lAKX
	WSRpOB7yV5rfYoWwvhTErkqpH1GL/4KRwSIOoG5d4ErrsNcy11G935U4DHHgLG/3
	3K46WhPZhfife/+m/PV+ZtfHFSa4SEvjqosAbBTzECRLD3DB3l5kO3AnRXN+29K5
	kVySPPI6JTnk9wLHaXuAuUROQi/z/OXDhX2R7VaGpdFlp3TamlIGhTYTEvCuHHr3
	wlCxty0DYKoaU7NsxKGURZq8OKHUxnKcJalnoUabQQSc5+OR7jSWnpNZaaUojuvJ
	KiKuqpuNF13qT3PSUqWCqQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798517082; x=
	1798603482; bh=KQObetxpL7m2ma5tGCIFbbqZCaln1z7zKcqbTYY4xYc=; b=K
	9W2SgbUaDTeRNrGHS0IMY6HjVrsljXUfgqepx5proLwsHx61LY2McKOaYClK+wJa
	WxWqXcmslxMTC7FpQPJlrl0kfPEs/aOZ9tz0cUYFDHGvREJj5bJ0qF1ZIACwSlng
	CNUlKNIpGjIv/Poxst7pHkSR99SOfxa47znMNNMHBJ6BlIc1G88Jf98qvkFGWuA+
	yxKAU+xqS6V8xek9bpQa1wwA8fRI8kZe9r6rnBmRt4J7sMSbWIJHl+xHYfeq3efc
	3b+LWe2oWEgt6QYcv+J2IusjFUrsSNhEyBfq2HnLQScq9j8rrDpCpMJh6Hh1QuF8
	p8zNK9Tiy3mNj7/8SeEIg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=heerink.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798517082; d=heerink.com;
	mf=PGJyYW1AaGVlcmluay5jb20+;
	rt=PGF0aDExa0BsaXN0cy5pbmZyYWRlYWQub3JnPg==;
	s=fm1:rsa-sha256:fNWk7z5zplNHVaDNUJJMriBgsRZveoX5CVv8+pECSbf7r+U
	XxKSVx6bDwkqJvm2M/pFvglf0x5H4n1MrVD6ZYiTAQbSxe7E9qGnWC9r/L2dKK4I
	dGv9aGc7RsORwQAInnNZreRiJkmTo5RzJZ2Dc+9VDuZW4BMpL07GiW5G3qOOYZEE
	qsyAl4WKiIObamezzQalph3DZooneMGI7PWur59YODlBIExGIC3JROXRGt+k41yW
	XhAztxMkJ/U000/6xbSYBBIfzab0a+QzOUyj9VcBS3tJsxHEoWYnMC5rGeSvaG4l
	jhQoxM1UWQNafYVDzuhBjZnztmi/TVK/LA8lQEQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:3B9JQfcr71UnH/3cjgJLPIDO8H+ROb3CDPzKeP0XOL8=:89dEVrEeDX2gMVuj6IsT6DaF2AsHeEhE0sKn8N/bDwU=;
X-ME-Sender: <xms:VzEzawFwI5YGKhgeEemC60VBUz8zcFQOJSzqrtt1tWHx4oDJuq2w9Q>
    <xme:VzEza0JqMr4cWOk_QE-D2C4VMzw9_BHzD9alWxX62jf3v1sQFLPOTy6bYwlHZacwY
    isiq9BwtH8KbohHHYZp7LZHrJS9cVlM2XT3lSxB-GoBV3oNzyla>
X-ME-Proxy-Cause: dmFkZTE1RXe/weyASSVJtKmi5009KwLeuxP6w+Ni6DFvSSkNc1Y0mxP1wA5hQaCEYZflu5
    y7f3LOoOJrzRHUUHMMpxgsVOSI6almH1N0E/EBpivFrE7sL98YzWo6i6sarvMI1K7XvI0U
    CnNPyg7VV87oFOqTh24DRhTL9VtT6L++hTlXkQJzZJSig23IK9JfFpDBFnrGiF1kBu68LC
    GvVfSsXWi3vmTHoX06iI4UlN7ly6UH0RekNsKfFiRKhRz2IRvf0F2vV4xtNLaP6+hzNW0x
    yCywPxAbBAjn+I89/jF9PArfELop1MMaEsi1UybWNP6gqb6BtvSijurUJ4tEFKMnbR0xh+
    scTTl8yQJmA+Jj21ZjS5k39Wrc8pHe76r7UGz2QC4m+pDn6ynl2t5jFfrVk9dGVotvQ5O9
    fmGSbHqtHOhs8OK4wXouKKre6VjfuEJG9ADLe55kmFlhhO3E9fSMEDbRxWVNTeaIWaTVR0
    aVXkrtI/WrzzFJJb5h55terNvW8QpReCK8+0vH+UPk/302T+KYEewCmZnOqMfrUur49oHx
    oO03a9uVo8MYnzn2CRrrPFVtkB6w1dbOV1+OdiGJddoJvf9c9sSLqh3lY+yLfooTDIfluI
    DiWt/x0XK9BmWwcUOeOolQZAsABhvvKzJTQEhu37E5bgImcrR16Vnff+R7lA
X-ME-Proxy: <xmx:WDEzaycZ2BguwtBsGgmLdT5E3n4uFH8pQftkNa4DRywdmI1292rfCQ>
    <xmx:WDEza84tP0u5i9cSmhciaZj0u7myKwG8rjOYCRxi3k6TX5nXRONM4Q>
    <xmx:WDEzaxtpqvJmxFeCGrF6LMmK1k5W-wlWIpPKbSWc08_ILo5W4-9inw>
    <xmx:WDEza0hiLg6zF1lnSHYTlIbKky8QobeT6CcbQfnwNC_IAzES4LX8vA>
    <xmx:WjEzazmBml2j8RSfOFTdKgI5UPrIohK0KvPaMFCGo3fDcDu40iE_MQpd>
Feedback-ID: i498840e3:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4611832A009C; Mon, 28 Dec 2026 23:04:39 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 23:03:35 -0500
From: "Bram Heerink" <bram@heerink.com>
To: pietro.terrizzi@suse.com, ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org,
 "Jeff Johnson" <jeff.johnson@oss.qualcomm.com>,
 "Baochen Qiang" <baochen.qiang@oss.qualcomm.com>
Message-Id: <fc59a213-183e-4d21-8e46-a3a9eb7fe19b@slotai03m01>
In-Reply-To: <c9da28c7-51b3-4ae8-94e6-4ca8aab41fdc@app.fastmail.com>
References: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
 <c9da28c7-51b3-4ae8-94e6-4ca8aab41fdc@app.fastmail.com>
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_200446_415327_D6641E96 
X-CRM114-Status: UNSURE (   9.50  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

One more data point that may help find the cause. I went through the
history of ath11k/WCN6855/hw2.0/amss.bin in linux-firmware and read the
IMAGE_VARIANT_STRING of every version:

  2022-03-07  36f2ea9f7931  3.6510      eval_v2_TOQ
  2022-04-24  be63fc0c6ca9  3.6510.7    eval_v2_TOQ
  2022-05-30  82b0ef7166e2  3.6510.9    eval_v2_TOQ
  2023-02-15  c7a57ef688f7  3.6510.23   eval_v2_TOQ
  2023-12-21  17509e53b97b  3.6510.36   eval_v2_TOQ
  2024-01-30  5217b76bed90  3.6510.37   eval_v2_TOQ
  2024-08-13  c362cc882ea7  3.6510.41   eval_v2_TOQ
  2026-12-15  d2f64dafe28f  3.6510.45   eval_v1_TOQ

Every earlier version is a v2 build (HASTINGSPRIME_V2). 3.6510.45 is the
first and only v1 build (HASTINGSPRIME), with an older QuRT kernel
(03.01.27.06.00.00.03 vs .08) and a different segment layout (about 210 KB
smaller). It looks as if the v1 variant was shipped in place of the v2 one.

Bram

On 2026-12-29T09:58:06+07:00, Bram Heerink wrote:
> On Mon, 28 Dec 2026, pietro.terrizzi@suse.com wrote:
>> Wi-Fi stopped working on my ThinkPad P14s Gen 4 after updating
>> linux-firmware-atheros from 20261124 to 20261224.
>
> Same here on another model, with the same card:
>
>   Machine:   Lenovo ThinkPad T14 Gen 5 AMD (21MC003FTH)
>   BIOS:      R2LET43W (1.24 )
>   Wi-Fi:     QCNFA765 / WCN6855 hw2.1 [17cb:1103] (rev 01),
>              subsystem 17aa:9309, ath11k_pci
>   Distro:    NixOS 26.11 (linux-firmware 20261224)
>
> Same MHI timeout after about 20 seconds, on every boot, also after a cold
> boot. The amss.bin hashes match yours exactly (.45: 3557a7dd..., .41:
> e12b23dd...).
>
> Swapping only ath11k/WCN6855/hw2.0/amss.bin back to 3.6510.41, with the
> rest of linux-firmware 20261224 and kernel 7.4.0 unchanged, restores
> Wi-Fi:
>
>   fw_build_id WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41
>
> So on this machine too it is the firmware, not the kernel (7.3.7 and
> 7.4.0 both work with .41).
>
> Happy to test a candidate firmware as well.
>
> Thanks,
> Bram Heerink

