Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC562606A31F
	for <ath11k@archiver.kernel.org>; Tue, 29 Dec 2026 02:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4U/KleVp;
	dkim=pass (2048-bit key, unprotected) header.d=heerink.com header.i=@heerink.com header.a=rsa-sha256 header.s=fm1 header.b=av3pLcwA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=poAtn+o/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DnR3KxrJug+pIsKfb0wm5PQsAsiLAZ2W0Wpccr19S0w=; b=4U/KleVpgbmV6p
	+A72ZrI+bjQQ3Xfntg63EpU/sPVKMQNnFQFf26pyi/tbErcWhd0CV7qQaYoeS8ODbz6VKxSEoYk6L
	Ty3PjdYL2CCRrzfxVvzBY1qK2CMf9Ul8CzBxlDGrz1KbWTiKT1v5f7oDReXOdKgJybT9YbtxtiXvs
	aYyZeGoLUgSd9iLAFgzNPZtBZzChyhzKsFcq4zlI+facFPwg2PZjalRwi8KT8XmbJEL6jsFWIJrB5
	edEvI+POmfEyueO6hAKl9mdbNPCS2XwkwGiiwyo/5Da3CwJGg/eg9vLnBWDIOVc2tDmlOXmAWHhkR
	7jAzwxI7bHMnhMld9tZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNQN-00000003KbT-0Drq;
	Tue, 29 Dec 2026 02:58:55 +0000
Received: from fhigh-b6-smtp.messagingengine.com ([202.12.124.157])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNQJ-00000003Kb9-0qWM
	for ath11k@lists.infradead.org;
	Tue, 29 Dec 2026 02:58:53 +0000
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 72E0B7A00DD
	for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 21:58:46 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-01.internal (MEProxy); Mon, 28 Dec 2026 21:58:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=heerink.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798513124;
	 x=1798599524; bh=DnR3KxrJug+pIsKfb0wm5PQsAsiLAZ2W0Wpccr19S0w=; b=
	av3pLcwAw0ZvsvCwcpyQdQWbh269bvp1TYYfGtauJ1OsBlQtYdYSh8lGGad1GDbA
	7OoF66MB4ZG1RCmp3QOcxDFyMhUYEUvXSOeMWQAP/hST555HPdWNeiRWHPLOWhqC
	E6Lc7BzNDqeAW6QNwT3Kn3qkgfiwWhA4n04KUMkNTMkpzVDJ1tur9iA+svpiwDDz
	qZKb6lfbgE4l7Jh3nque0Rbjtglr8oyqebShW8nObd6lBsreTE2Xf7C2ofmnwatH
	SsJbFm+4J9YZeTtBW9QtES/y2UweW2zbU85ZhVZBHSv+9usoQSGdmUmTt3M4MxOM
	AJUbIf40CxVoA68owgnfdQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798513124; x=
	1798599524; bh=DnR3KxrJug+pIsKfb0wm5PQsAsiLAZ2W0Wpccr19S0w=; b=p
	oAtn+o/JQwlPUpxI8D0eEJmlbCiqGtWGdxb0kOJw38jV5M2dSAif/sVaC5aBRrbU
	EYeDStjFCMA1h8zYSB0YHfWo2C5G0+tIQvnOm4gbIdiDKWYSqxcx4G1mKds/rt/y
	kHQWnQeGKeKXl1WhQuOb7tgjcb02+2583d0kLrtPQrqoJovCNGshouI0cKNDr24q
	6HEIYBGME3u78uiql4yCuWSCK8vtBnRYnIleQXN7jb/i/z+2udC7aHuzQDYD1o4s
	hKiSpyyS12HN3mTgXa3xYTEtT7BEtByuJkcaryi4gYgFhPjn68bZOpM56KvJ71F6
	PWVjk5tAEiyDX/T+J+IAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=heerink.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798513124; d=heerink.com;
	mf=PGJyYW1AaGVlcmluay5jb20+;
	rt=PGF0aDExa0BsaXN0cy5pbmZyYWRlYWQub3JnPg==;
	s=fm1:rsa-sha256:Ko6wSRFyWeZLGRchDYfsa6F9Bh1GyjQsWTZ+pUQV9Eg11WO
	OfHaA6LHNivpdhh2S43z72NphJbtBwYetvLg8pY00Yd9axjHAfsLpuqEfgy6zNZl
	V+kt1WcDZhFg+cS94ySqUMEzfvAWE3NsvQm9xvYrsR7DvTd5+BTO/+nF6OAWmgpP
	x8LZBlxYKY/yxFAjzF/KePk9dMyhIPbCf1AB+esg8HxXfL7xtW0r58PWD2GH14yN
	ddP9ccSsW19PLXm3WHjkJ+FlpTNyjtr63rKodSVMmiAPdwDIczv3cBhLjwHqY3ez
	RPigkm6Fs0G5CVdXT2QEWBGr9xCSfmvL39Z05Sg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cJGsd/wiEh3CexbWBxJ1g+E/xdN481IoUrS0JiqAtxQ=:2qsbviRzRGmgVSUl2ss/Q3x/vk3vpCF5ofe8LeGZWBI=;
X-ME-Sender: <xms:4SEzawGcxTMaUophU8t-ShIEYqdW-Q9hFeYlPNm-ommuq4S6jCZekw>
    <xme:4SEza0Imxx8GpZV_aVafu7GIyAFmpucxu7sXp1Zujou-qX97pkyosEnucjaIAlMkh
    34uBWafof2EQjARLGyKdAw6KutGlG1UKclE6v2DpsJpv_G98XI>
X-ME-Proxy-Cause: dmFkZTFP+o9o+dWz6uALJyxEcV/DzMi3mcXCvwYYdrj0bZaJlHsz87H9EFXjqqdPh7FcCK
    S3tUNwBHFTJsq79vohRbc1b2tvxJRod5PtT6N8RUPiwRuailXDTBJr2gHZ0rEUO7/ToRwc
    G1nQLDaRjJtW0+YpUNjL/bitzlsrlMAxfpSZoK/nI1VYmJiEt5oIx4Rhj3EyI14ETpecgM
    zas9AXKipEbcXMwY1eSBhTZL+sijm8jcWWCtwZi6s8dcv0NcgxAt3DUsWO9CROQx7RqxNP
    DHv3FlwNwqFVxrlxcDJYjVbJ5RIFr3xBvfxefCTWH7TDcjoizW7GKX/kl+x2VH6k5TGUZh
    I/2tDQ9/S72vZU30UbtMsxGRdAMbCSYtnw0F0tvhzgEoP3lhwTHDJJKZe70lNN3J4psxHo
    slR65PWuoZSRD0BRtdj3Atyvj3nM2wgb/V023SSlRRK+fPPxt5FFVWcz/091cl2g2qXnVL
    KWKallVGp3U4DYdsX34VryCZXTAB7ea7AVn2wkYVV97ewKbLTSB+JCqigll1TOxwT3E43B
    49Thttl+kAFF1PEdL1+6PrhRkImvQikVhDzk6/85SSu3uQ1NLa4EwMG+RS8wLINCfh8JsE
    q0Id3NsCAjRQWQwcmjNSXQHpYVcHC30mtj4In61pZxwBEh9uE+kjgDv9+tng
X-ME-Proxy: <xmx:4iEzaydlLNQmLHfSOilBhpKvsevmqGdCVKrGIyiD1lZrrRnjgAMh3w>
    <xmx:4iEza86Ja9oI_SHH2nknYuqMvVW0FNvUp_f4bD4mBkmZGFnBwA5P-Q>
    <xmx:4iEzaxuVNZNzrvFEVSiac1ieV5DMWMBmh47h6VHTb0gCex9aIgWBmQ>
    <xmx:4iEza0ge-AL5oJ1F-QIi_bgl4snPqlqpoIZCfWWrjTnxByYISTQ4wA>
    <xmx:5CEzazl9U2xBG93TTKC_XmnRO8oMeApq47ithpsUY97MPXB9UY_UlOpG>
Feedback-ID: i498840e3:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 3FED632A009C; Mon, 28 Dec 2026 21:58:41 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ALuNYRE-BPxk
Date: Tue, 29 Dec 2026 09:58:06 +0700
From: "Bram Heerink" <bram@heerink.com>
To: pietro.terrizzi@suse.com, ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org,
 "Jeff Johnson" <jeff.johnson@oss.qualcomm.com>,
 "Baochen Qiang" <baochen.qiang@oss.qualcomm.com>
Message-Id: <c9da28c7-51b3-4ae8-94e6-4ca8aab41fdc@app.fastmail.com>
In-Reply-To: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
References: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_185851_871438_97C82628 
X-CRM114-Status: UNSURE (   4.54  )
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

On Mon, 28 Dec 2026, pietro.terrizzi@suse.com wrote:
> Wi-Fi stopped working on my ThinkPad P14s Gen 4 after updating
> linux-firmware-atheros from 20261124 to 20261224.

Same here on another model, with the same card:

  Machine:   Lenovo ThinkPad T14 Gen 5 AMD (21MC003FTH)
  BIOS:      R2LET43W (1.24 )
  Wi-Fi:     QCNFA765 / WCN6855 hw2.1 [17cb:1103] (rev 01),
             subsystem 17aa:9309, ath11k_pci
  Distro:    NixOS 26.11 (linux-firmware 20261224)

Same MHI timeout after about 20 seconds, on every boot, also after a cold
boot. The amss.bin hashes match yours exactly (.45: 3557a7dd..., .41:
e12b23dd...).

Swapping only ath11k/WCN6855/hw2.0/amss.bin back to 3.6510.41, with the
rest of linux-firmware 20261224 and kernel 7.4.0 unchanged, restores
Wi-Fi:

  fw_build_id WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.41

So on this machine too it is the firmware, not the kernel (7.3.7 and
7.4.0 both work with .41).

Happy to test a candidate firmware as well.

Thanks,
Bram Heerink

