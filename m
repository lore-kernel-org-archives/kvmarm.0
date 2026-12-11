Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990573;
	b=Q9SEDHXMk8EJS8nPtSgcdZEF9ER7Diu/JV1E7Dw1/GZ77EUpO0+2qBgNKXOLKrayMxSm
	 NgiJDUCKMd0x9xAZ9fg7gLhYCNFlt3Xk12M9p9XONiVPW15VuDgQ6qU5kMT3wmS4F7TI4
	 N8c+Qss25aODOls8vpQxY5TT6t8pTIDtKAqsumJtB8hmn1TXEd9FUt/ypDWCJY0p2/h2I
	 zpJB3ot0fgSs+AzBRwHku+W7oB1DPjGTIrA0rRm/Hut1hvADDAvNm5s+1dIZ8mu/8Yfap
	 gBlp+HnwFqbQKrCpQO650Gn+yvjXTaT/T1cIYte1gJEndyMipXsuraKIJUI3DpdkgOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990573;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=eA6JU4xEJrVXB8njYJUVgtt1p7Hal9rJS2M0VJf8ohY=;
	b=jV+ReSmAo3/lTLkDi8QKfqvRu+yN1vh3MyaC7Yvba0WvakCHuIIoXtP868cmUofcZLlh
	 GG2KBfYSNDMiiSUb3c2isFU4SxPcJ+fEhJHc2/rOEGckyYozJgEFZAyoZwqugQBmhPeFL
	 O07+RJjlqhCfN+Cd5tauL6z8jniX/YAcTHkyoVIur1EzrXH7OaKBHSBjP4s2pzavHL0pZ
	 y69j6Y8sJXuRi6uae/whAPeSG0NA9j6sjIkPt+yUpwRtjJZIJqcoSC2Gtr0k5Nwhey0gW
	 d6GOseyFezu1dW4HVckvFmBi4ncx3fZulVGRS296M4gOGYAFlAKwY5Ej/5RJIgZfvDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQGBwsxD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73341606A32D;
	Fri, 11 Dec 2026 12:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQGBwsxD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F9C11F00A06;
	Fri, 11 Dec 2026 12:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990573;
	bh=eA6JU4xEJrVXB8njYJUVgtt1p7Hal9rJS2M0VJf8ohY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=eQGBwsxDgVZV4SHO1TIk7wUUwXC9tHpcX06oEIA2me93o5i13zea9tb+WrNNJaW3Y
	 DGhx2BQMRszbAxrDAhsQS+tzXPmwQtmK/lX6M0TsoocwTD8zorNUWaySkbyZ88jE94
	 sE6SnioDUcKnYvC9TBypH0WIUg0iiOEPFdZkMlW2uHJBN3sQ2ZWJUUyZAo827pCour
	 2xqNkJKlv2W/6hxmfB9xgIBLqhqAL/ylnI1V4MY1m/4rpbsntzy7qg4euPLdo7DqlL
	 e/C9kq/D2vEP7zjC9dqJueYnxFDCigNa52nkkswsRi1/JAKKIIETxH4GiGrb+mxr2Y
	 wr6/FB+SJgbxg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id C9D65198003A;
	Fri, 11 Dec 2026 07:02:50 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 07:02:50 -0500
X-ME-Sender: <xms:aeYba1GmaCmZXfgpRUOJgv_18aLfUHDV6QYfbtVGrhm6RYfM0FA0ZQ>
    <xme:aeYba1JqNhMzonXD6ufFWFsAh5fUif8EyeNdVRwZIUkcwpNm8UqIxp2G5fWD-vXzS
    mDGvK3NJ7D37NkM2TecNdwzDq7e40gr3n5Lqie6ZLBjgOCw7DJ1AsnWqQ>
X-ME-Proxy-Cause: dmFkZTGfZipQ7wGsuVIjaM6FnFyD1vOsEHPO/v7AB/hFu38kXkENQJDy3v897plhyahK8H
    ZB+zhQ9CP4Ta8Nnl0W/Es0JBxJ54wy+Qscb6h42jvGiB96GvglQNH88XbS5DoSmRGEmisp
    YCxkBepyCn5luflImmbuQUYwruVgmSwzXMKAuLK1JyhSRMB22DH7vRsTaNPByBYKnqQRuI
    hS+dcf9tceTzh90Oz2fHctnmRWg4Rd9UiXqBZkS2m4fRavtONfwVNAN+6XidlKzCxqZFmn
    m7MPiU5Wlfe1f4OSbP2ZPGxsWABikhVPrXazCdbcdQx5N0PuArKk4aSzAYEZrU9uhUAUh2
    3yL5HzNguRNAxYwflGgpBuA6SRhx/3rGiGoIgVAwNM3UoGEH+LzAt72OHiYUVoOu7Cl9fp
    yEgNoWPjI0NJ3D+PbCix/YkU69pjjZF2FVxLWxDWED77Nw8bzmSHMw7uSRjIGv/2GP2TI3
    UO1wtKI7hmy9T5eJqZDyd003tZSbvCye68EZdiRN+2tWpngDTJBS+x3hnTf2j48WM2CAIn
    uzunTwyCqKWYMogrFxp14ffDA9axRHvMQX2lS2ZbjxEIQF2E/p1JIw+Qe+KwuAZ9hyqjCD
    Eg/+vU6tppq7Dn5TTdWqU3ddxXGHrKK44pMjeDO4G0d852HVIopVDr7rV1Kg
X-ME-Proxy: <xmx:auYba2aPuB0l6sfDWrb09EwDUk0Cr8q_rBopKseKqlT9G3Kjn1iS9g>
    <xmx:auYba9Hz4xXeoifPCxizVTvjEtNTzsZwkmD236K0SLdHNBJEZ60M8A>
    <xmx:auYba6zwi2rF2CIY43WyN9wjMVyS_1VxYTctSD7aWXJ2cxsXZTZR0g>
    <xmx:auYba_lwTQKYoqCXY9__9YSmQzv-Ob2SfZh4GZ5wkADi2Afb2W7VZg>
    <xmx:auYbazmfegjtgL0hI6d3WqTpw5DMt00dCjsksYMQ2he2U0Hvz1A2uyYq>
Feedback-ID: i36794607:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 9222E32A009E; Fri, 11 Dec 2026 07:02:49 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ad96sRbd30VJ
Date: Fri, 11 Dec 2026 13:02:29 +0100
From: "Arnd Bergmann" <arnd@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
Message-Id: <28cb254f-af41-421c-bad0-b2f6f1c0549d@app.fastmail.com>
In-Reply-To: <sashiko-outbox-261412@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
 <20261210145406.2786343-3-arnd@kernel.org> <sashiko-outbox-261412@kernel.org>
Subject: Re: [PATCH v4 2/4] arm64: dynamically enable st64bv0 for SVA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 16:12, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should this section also document HFGRTR_EL2.nACCDATA_EL1 (bit 50) and
> HFGWTR_EL2.nACCDATA_EL1 (bit 50)?

fixed

> [Severity: Low]
> This question rests on an ARM architecture detail that could not be confirmed
> from the kernel source: can a CPU implement FEAT_LS64_ACCDATA without
> FEAT_FGT?

no, ARMv8.7 requires FEAT_FGT

> [Severity: Critical]
> Does deactivate_ls64_accdata() need to call update_sctlr_el1() to keep
> hardware SCTLR_EL1 in sync with tsk->thread.sctlr_user?

fixed.

   Arnd
