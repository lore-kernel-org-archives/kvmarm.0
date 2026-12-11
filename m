Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984650;
	b=RpI2sWboA2kqsk1VgeLdKGLKcvF1UqY3aSeHEYODuBpLaDK9xSnqtyv8Kjoi7lBc1Olh
	 f2Vw2tj4rFnHOl5UE6cuA/0W//UXn35UNk12v85Xw0eM74pIU/X5uggDlEx05szv5AzPw
	 go3MFCIauTrPxk/fAST/m9RQAw+vofi6uiG83X72JNTm5Rg6tB2yY36eHEwnYP7zS/xZ0
	 A9fxT2rY9HTu0oMYbnbVeACKyyciIJIJhiI/VjWaiXzsUucyxftE9SLYPIzrixwS1imG5
	 RfYZm7e4XG4JhPxuxLTji3TAVwttDzqszZMBEHeIu/9rWBhr2MAQkXSstgFUS5xcU7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984650;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=gEEU/Ui8ZXjQ8VHoGITozyXnYb7hmz2WYmfTTGN29L4=;
	b=J2F4hZ4C3UqLcQ8NrufwuliC1GwY0ZqosVWr99XrAxTcFJQPZrL0Ip7ZMVWO8DIWR4gb
	 Af8Xlz27OpFxe6UG5YThPBzuWufJYUWIP2rY/KlFFt5io8Zan3hC2wAV1H7A8CTExC3cm
	 egqWYnn/Pl8lno74VAFec7Ool5F+VErY4wr8fEHaf1xxLPJiAzt5nNkd+0QMyAWi3cWrs
	 SHKP2ehioYlXtoY/sIiyI5MnREOZzjbMETQKjDxhstUuJPSsp1+v2YKGwkOoyY/UTOtyw
	 MMDocv2dR2B7iXQkByHn/CLlxZFKLDvfDDEbZXXn9y/YqvEXtKZfOKfTaF1YPXqtCLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmpGxWZI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5316D606A32D;
	Fri, 11 Dec 2026 10:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmpGxWZI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 291FD1F0093B;
	Fri, 11 Dec 2026 10:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984650;
	bh=gEEU/Ui8ZXjQ8VHoGITozyXnYb7hmz2WYmfTTGN29L4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LmpGxWZImtRgsuMIvoJTfEz5pfgo4WVsc9vThox1wNNFI3FYFFwqOvKyC+E1K+9Cf
	 DNfCfbMguvytAphqaIkMjohgDDJN/RwxndCD+VHxCMVmh4xyA2NxfTiZ/cyMsAWQGX
	 s2fBXb4/7vrz3HyW2RRE7jplMr5hF3Y+M2mIxS01JMPobyWIU7y9PgdH4Yl1iORlS3
	 rCv24/UyIOORtqT1X9lVysdabAg/iD2wJVWY9Ih5wN76bE9M9OiVPVAIeGNf8mPcxv
	 LJJU9b0D8vUazzXM6hDS/JFSKDKbZrEqrwo6AG5WD9zJuAmOTv4r+yVK+S3rHAQ1eV
	 yPLynM5V/Em9w==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xbxnM-0000000A3gj-1kGj;
	Fri, 11 Dec 2026 10:24:08 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	justin.he@arm.com,
	Dan Carpenter <dan@pereq.eu>,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: Revert "KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS"
Date: Fri, 11 Dec 2026 10:23:59 +0000
Message-ID: <179698462867.2285069.213381761548193077.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211095007.2284301-1-maz@kernel.org>
References: <20261211095007.2284301-1-maz@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, maz@kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, justin.he@arm.com, dan@pereq.eu, stable@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Fri, 11 Dec 2026 09:50:07 +0000, Marc Zyngier wrote:
> This reverts commit 5651590be08a6dc7e36cbef415c8f23af1cda4d9.
> 
> Directly loading the vcpu on event injection opens a can of worm:
> Nothing says that the vcpu is in a state where an exception can be
> reliably injected, as it may not have been initialised yet, and
> the state is essentially unknown.
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: Revert "KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS"
      commit: 751b8a1fd1bb19d7523f29b8ae1b666d1dc92b1c

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


