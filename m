Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98048606A325
	for <ath11k@archiver.kernel.org>; Fri, 11 Dec 2026 16:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GPfQQbnR;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=rR0yqCdT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PrxvDykbv1e5qZrf6vJFCSdEfUTo9zKcyx8qsf1lS4s=; b=GPfQQbnRbMrNe+EKCqSICUhVEX
	/K00P9P5Xr1r/KSKeuDjOk2B1gVQ+YjiEeJ9N2nVdF+Bq37G7z/UJDeumgGwlXXExSKuLWl/IUUhO
	h77UZKlmRxNNOtUFjm/OZK6SccFJEkTaXIwXVPcLOheKjpi4rQX2pouK9XV7hcMwwjbB7R66CaPmC
	fNfw0bmndy7M/cOawlsgwnQgBNMxoq1FGRwCW1yBl1uqhVLVwjlvOav6AsqKtRIQ1KliAM/hqz3N1
	M6u9U7+JIt/MSuLaBpf4dQsMciHIeISi+tvcP+uka8PGZGrgy6OtG8mt+l+4RQXi+cmsXT9UxLvmd
	wMeSFJ9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3W7-00000001L08-2Nuu;
	Fri, 11 Dec 2026 16:30:43 +0000
Received: from mail.toke.dk ([2a0c:4d80:42:2001::664])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3W3-00000001KxG-2qIA;
	Fri, 11 Dec 2026 16:30:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797006627; bh=PrxvDykbv1e5qZrf6vJFCSdEfUTo9zKcyx8qsf1lS4s=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=rR0yqCdTXNukFG9/HwwqDXCOfXAjUN444dh5aAcAXiArONDNZHyMhjQlLSbFRYoy8
	 9dEulY+RkSDNp5ZOPYEsmQWl+n7HwToK7B9BlYJ7qZqiq4vtUrnqmaOvaFopqFkVvf
	 z8kYdAp//ouxjenpeRXCWtzXkC0Yiw6BIXROhwKYX0KGcKiNmvOzPyyLgzvABHrjl0
	 4AZIfx5Ap5cubyaA00C2zxS1epODminJrzC5aW7zdAVzzFX7uun74mfrGx45ZBUTOk
	 iJizHIYQPkLWuOPoXrcJWzi87GdcZKKxcDY2RLZMpDvT+GqnPDP5UKWBqsoYAqXEjd
	 Ymn20KurxjamA==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Benjamin Koerner <bk@simonwunderlich.de>, Felix Fietkau <nbd@nbd.name>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>,
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang
 <sean.wang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jeff
 Johnson <jjohnson@kernel.org>, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 ath10k@lists.infradead.org, ath11k@lists.infradead.org,
 sw@simonwunderlich.de, se@simonwunderlich.de, Benjamin Koerner
 <bk@simonwunderlich.de>, Harshal Gohel <hg@simonwunderlich.de>
Subject: Re: [PATCH RFC mt76-next v2 0/2] wifi: mt76: mt7996: spectrum scan
 / IQ capture support
In-Reply-To: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
References: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
Date: Fri, 11 Dec 2026 17:30:26 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87bj6rsrtp.fsf@toke.dk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_083040_151844_58AEA55E 
X-CRM114-Status: UNSURE (   5.68  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Benjamin Koerner <bk@simonwunderlich.de> writes:

> This patch has been tested on a board using the MT7988A SoC and MT7996
> Wi-Fi chip with a recent OpenWrt kernel (backporting took place as
> necessary). However, the patch should just work fine in the normal
> kernel tree.

How did you test the affected ath drivers?

-Toke

