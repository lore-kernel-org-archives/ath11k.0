Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDC7606A336
	for <ath11k@archiver.kernel.org>; Sun, 13 Dec 2026 21:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=elqq143S;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=unH5g9IL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u/v2RpLn/rSBFu7vKSqQ0mjIM7gGrcj2ptXMZc5IIRQ=; b=elqq143ScMibO9
	appN26Zw2VFMDArpjvgAKhn5VnnliAN5IS5xbxEWxiTiLF8gOqHBVyDAAzx+13BThDSv+Ypu49VOy
	4hnsUgn/Fn6gJci1P89E8vRiVZ2cmGnB9JZfg4GoNj7/kSXIkNkg986rN5QPpZO6U4tuO6JexjdMO
	QUNK10f5wSc+BRpxXyZeKJPsvUeGmZqE+nwOJjTdRyWci43FEG7m2j/UGzSepFeLieDpUIcfgMdBF
	3XXn57Bd+o+rsOIkK3ofZh1mra808bi34zTOO4Udxi17WgscqN5lxkHThMJbQCrAUUAQS5JbbWhOi
	5ElB08Fq2DiLfTVJNXvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcqyd-00000005kBp-47kF;
	Sun, 13 Dec 2026 21:19:27 +0000
Received: from mail.toke.dk ([2a0c:4d80:42:2001::664])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcqyZ-00000005kB1-1zFi;
	Sun, 13 Dec 2026 21:19:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797196753; bh=u/v2RpLn/rSBFu7vKSqQ0mjIM7gGrcj2ptXMZc5IIRQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=unH5g9ILCGaxbG+08jyQ/6fgmkKH7lq3U+vyxpUER8xIoG4yljVPbfT+AP4uKyMpP
	 mR/9vrfpMaHniYdx7nXP7Vy0u29Dn+V+FUvbLDddJ34GDGQOhbDGeC3AkbjvRa0y4f
	 UCsIzbPhZxNTOe2uPbvSpMk+L621IidDlpOiS7PkQZNOZnygl7REHbLOOJsADRQUY8
	 wXsMsmMsP8DEml+2hFo+nn5h0z66NrnzDxKn4A7YFLVUAOXccxuUFNjBagXGjK9uan
	 mHSW+0h04SB5Cs2jTDGtIOO/JxWct85u8Z72JilFSvazcKMVyf3nDq3TKYtTdth+2z
	 8fn/dhSXod/Ng==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Sven Eckelmann <sven@narfation.org>
Cc: Benjamin Koerner <bk@simonwunderlich.de>, Felix Fietkau <nbd@nbd.name>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>,
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang
 <sean.wang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jeff
 Johnson <jjohnson@kernel.org>, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Johannes Berg
 <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 ath10k@lists.infradead.org, ath11k@lists.infradead.org,
 sw@simonwunderlich.de, se@simonwunderlich.de, Benjamin Koerner
 <bk@simonwunderlich.de>, Harshal Gohel <hg@simonwunderlich.de>
Subject: Re: [PATCH RFC mt76-next v2 0/2] wifi: mt76: mt7996: spectrum scan
 / IQ capture support
In-Reply-To: <2085841.yKVeVyVuyW@sven-desktop>
References: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
 <87bj6rsrtp.fsf@toke.dk> <2085841.yKVeVyVuyW@sven-desktop>
Date: Sun, 13 Dec 2026 22:19:13 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <875wwwswtq.fsf@toke.dk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_131923_983000_3E7F7861 
X-CRM114-Status: UNSURE (   9.11  )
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

Sven Eckelmann <sven@narfation.org> writes:

> On Friday, 11 December 2026 17:30:26 CET Toke H=C3=B8iland-J=C3=B8rgensen=
 wrote:
>> Benjamin Koerner <bk@simonwunderlich.de> writes:
>>=20
>> > This patch has been tested on a board using the MT7988A SoC and MT7996
>> > Wi-Fi chip with a recent OpenWrt kernel (backporting took place as
>> > necessary). However, the patch should just work fine in the normal
>> > kernel tree.
>>=20
>> How did you test the affected ath drivers?
>
> The ath drivers only seem to have naming changes which don't affect the c=
ode.=20
> Build test should be enough:
[..]

> # no output - no changes in .text, .data, .rodata, modinfo, ...

Yeah, totally fine, but as you say, please include this in the commit
message.

pw-bot: cr

-Toke

