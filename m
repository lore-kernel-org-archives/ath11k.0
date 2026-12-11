Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E763606A31D
	for <ath11k@archiver.kernel.org>; Fri, 11 Dec 2026 15:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uep6aSUx;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=laFATTgd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F8qEb/rhZO1tteXq6ccwlE7SRp4qYPkR8nVTwoV0IBM=; b=Uep6aSUxjE9KpfIfaHprNd53Fm
	D3AryQ8U1LE23GHqkFYbKVstsNrzcmspn1gzdvRnFhpALMa4ElHdxustTsdQ97YcwwhQVi+Zn2RlR
	Iy55tSuOTNeFcYftHDsjSulIGxmeKsNnpcxh4rc8V+uOQft2Tp2GK5YNbO1TAzTrXuJHFxLkhFOnG
	kGE8qaTUvqLYg/qgy0gflj3/9HqCfeP638pSALpAlG6svK9ikvLsZibipym+wFlfdOr+zza59l0ff
	edPUllOTraj1TCmCIFvp7OfVPvpLCzyDAUdHnzirtAW5hjnxhrWMHTRpCko5AF6BexEQVsft3yUI9
	YKHs6+jQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2hX-00000001C2h-0Ofl;
	Fri, 11 Dec 2026 15:38:28 +0000
Received: from mail.simonwunderlich.de ([2a01:4f8:c17:e8c0::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2hN-00000001Bv1-41rv;
	Fri, 11 Dec 2026 15:38:25 +0000
Received: by mail.simonwunderlich.de (Postfix) id DB516FA039;
	Fri, 11 Dec 2026 16:38:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1797003492;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=F8qEb/rhZO1tteXq6ccwlE7SRp4qYPkR8nVTwoV0IBM=;
	b=laFATTgdoqmGkdDAa7tv9XOGv8VkUdWw/FSTrs0mAEmt6JsKoVnxsvBTs4uRkFsJ4LW4Uw
	bXpY2AeZQ17NadX9faxSkKhl2gjY+BsXm586DJX41PWXR+m6kn875Sot4988SXx6jqp8m/
	qQ0F5eRhpaZLmyUElJLJ3iGJGGMyTjcvWQbQqcLYboHe3aijxxn7T63IxR52KklPHDXEtD
	6PM0lhsw2moh6yOFc80Xuzen+PFDTq2wQkVAkfCdggnK5G3yY26wYxMhz6RGg1mUct/UB1
	ai8bDeew8Jv96We3olcmo2WqmF9b6wJWLg50IZXQUE2rUaIILsesVS/EFA+Xig==
From: Sven Eckelmann <se@simonwunderlich.de>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>,
 Sean Wang <sean.wang@mediatek.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Jeff Johnson <jjohnson@kernel.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Toke =?UTF-8?B?SMO4aWxhbmQtSsO4cmdlbnNlbg==?= <toke@toke.dk>,
 Johannes Berg <johannes@sipsolutions.net>,
 Benjamin Koerner <bk@simonwunderlich.de>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 ath10k@lists.infradead.org, ath11k@lists.infradead.org,
 sw@simonwunderlich.de, Harshal Gohel <hg@simonwunderlich.de>,
 Benjamin Koerner <bk@simonwunderlich.de>
Subject: Re: [PATCH RFC mt76-next v2 2/2] wifi: mt76: mt7996: implement spectrum scan
 / IQ capture support
Date: Fri, 11 Dec 2026 16:38:03 +0100
Message-ID: <12009453.nUPlyArG6x@ripper>
In-Reply-To: <20261211-spectrum-scan-v2-2-7026ec84466e@simonwunderlich.de>
References: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
 <20261211-spectrum-scan-v2-2-7026ec84466e@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart3422832.iZASKD2KPV";
 micalg="pgp-sha512"; protocol="application/pgp-signature"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_073818_199830_1F75EC97 
X-CRM114-Status: GOOD (  17.35  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--nextPart3422832.iZASKD2KPV
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Sven Eckelmann <se@simonwunderlich.de>
Date: Fri, 11 Dec 2026 16:38:03 +0100
Message-ID: <12009453.nUPlyArG6x@ripper>
MIME-Version: 1.0

On Friday, 11 December 2026 13:49:05 CET Benjamin Koerner wrote:
> +       relay_reset(dev->spectrum.relay);

Sashiko reported again some problems with this:
https://sashiko.dev/#/patchset/20261211-spectrum-scan-v2-0-7026ec84466e%40simonwunderlich.de

We all know that the relayfs code needs some care. But for now (as discussed 
with you offline), it could be possible to get the inode lock:

diff --git c/drivers/net/wireless/mediatek/mt76/mt7996/spectrum.c w/drivers/net/wireless/mediatek/mt76/mt7996/spectrum.c
index f28c0f3431471..fc6f9efe73b5d 100644
--- c/drivers/net/wireless/mediatek/mt76/mt7996/spectrum.c
+++ w/drivers/net/wireless/mediatek/mt76/mt7996/spectrum.c
@@ -317,6 +317,25 @@ static void mt7996_spectrum_relay_close(struct mt7996_dev *dev)
 	dev->spectrum.relay = NULL;
 }
 
+static void mt7996_spectrum_relay_reset(struct mt7996_dev *dev)
+	__must_hold(&dev->spectrum.mutex)
+{
+	struct rchan_buf *buf = *per_cpu_ptr(dev->spectrum.relay->buf, 0);
+	struct inode *inode = d_inode(buf->dentry);
+
+	/* read() updates the consumed counters under the inode lock of the
+	 * buffer file. relay_reset() clears them. Without the lock, a running
+	 * read() writes its old values back over the reset.
+	 *
+	 * The channel is global, so its only buffer is the one of CPU 0. The
+	 * channel is opened with a file name and relay_open() fails if it
+	 * cannot create the buffer file. So buf and its dentry always exist.
+	 */
+	inode_lock(inode);
+	relay_reset(dev->spectrum.relay);
+	inode_unlock(inode);
+}
+
 static int mt7996_spectrum_alloc(struct mt7996_dev *dev)
 	__must_hold(&dev->spectrum.mutex)
 {
@@ -376,7 +395,7 @@ static int mt7996_spectrum_trigger_set(struct mt7996_dev *dev,
 	if (ret)
 		goto out;
 
-	relay_reset(dev->spectrum.relay);
+	mt7996_spectrum_relay_reset(dev);
 
 	dev->spectrum.trigger = trigger;
 	dev->spectrum.run.seq = 0;


Maybe it would be better to later move this inside the __relay_reset function. 
But one step at a time - the relayfs fixes can follow later. Having relayfs 
API changes as part of this PR is just a little bit too much.


Just as reference the reader code (which must not run in parallel to a 
relay_reset):

static ssize_t relay_file_read(struct file *filp,
			       char __user *buffer,
			       size_t count,
			       loff_t *ppos)
{
	struct rchan_buf *buf = filp->private_data;
	size_t read_start, avail;
	size_t written = 0;
	int ret;

	if (!count)
		return 0;

	inode_lock(file_inode(filp));
	do {
		void *from;

		if (!relay_file_read_avail(buf))
			break;

		read_start = relay_file_read_start_pos(buf);
		avail = relay_file_read_subbuf_avail(read_start, buf);
		if (!avail)
			break;

		avail = min(count, avail);
		from = buf->start + read_start;
		ret = avail;
		if (copy_to_user(buffer, from, avail))
			break;

		buffer += ret;
		written += ret;
		count -= ret;

		relay_file_read_consume(buf, read_start, ret);
		*ppos = relay_file_read_end_pos(buf, read_start, ret);
	} while (count);
	inode_unlock(file_inode(filp));

	return written;
}


The reader is not blocking and the code which must be mutual exclusive is 
completely inside this locked region.


Regards,
	Sven
--nextPart3422832.iZASKD2KPV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQS81G/PswftH/OW8cVND3cr0xT1ywUCaxwY2wAKCRBND3cr0xT1
y0yKAP4lPLAEEAdrDisC1AP06mZ0l8VPZa4ObS9GYTzP6KGliQD/dled6ULknOxE
7aBeKVQH6mz3tYlNOgQhTKE0sVlVaws=
=7OdU
-----END PGP SIGNATURE-----

--nextPart3422832.iZASKD2KPV--




