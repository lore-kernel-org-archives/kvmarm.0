Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414041;
	b=hjIM3T3uxMWfdnGA5gxG0nrAEo7KXejxhY4AMfasIV1UXtO1vXGSuJenuAMM3I82JdZW
	 Q8p7MDA5Rz9xCrwlAfacN2utwWpF4Hh6QgKqfxfDFcUTnpD2PHV1ydLQnqdmCdH2NIKmW
	 N5SG5BV7MZN3qoDjOAkkfKknuOLtokY+t0mqWWXscsTZPcLCAQcxuT8z5kgL8QImFtXSy
	 8gIWhGc3YkdWmmYmCGnS4PUKkBjUKh8Tqf7CxZx6j6iqwykFgrB97TyBofgUHCrzTRu8r
	 Mu99T1FPTRrUN+IF0dgRIsRMFPcJPG92JVoEwnUOp4zcp+lQqoK0rkHa5+P5XSBhQrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UnR/sA9kOpA2xTajMpnvrHoqPKyCjGZRH1sZ+jF6HV4=;
	b=5imyP6bpXElXU/Ibt+THAjljYe6pWYsT/3DwFg2q1CW37nrMsHEhe+IgC1sqYFQd2mH9
	 Xcvst+0Pj0PjI1pbGEEWHbRhMNJgub9qz76t6UAoFzsmLUFWeQJH/k1e8MMTp0G2pjmtJ
	 WQrxs3EN3q1XETG4aIBIkR6eQgqvlZCztlKZL29OR79iy9VI2Ap3a70Q2ZZpmoIr3zJ1e
	 0Bq/nnisGEr5I33tP4gfoVXcV6lUc/7faZDyW+8xKlBjI9I+8RzsH+2AMiKz6JOkaCm5z
	 Ss078qyyuhWYsBLNfQvQWH3EEpd9tNMyM/c+sWq7KmEqeoFxPVHUShoh/mjXR2xIVBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwyQucxp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E0A606A322;
	Fri,  4 Dec 2026 19:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwyQucxp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 067F91F00936;
	Fri,  4 Dec 2026 19:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414041;
	bh=UnR/sA9kOpA2xTajMpnvrHoqPKyCjGZRH1sZ+jF6HV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZwyQucxp3kFFHISxYaEVbtw7d+/NqTYJFOunQbYl9BkhjKQZXZFS2W78hta7RxToN
	 5Mi6lV1bqqt/IXdLv7SMDp8maMxPLUU28PsWs1+p/MTaVRZCz19HuoL0QMWhe5Fs81
	 k7H2CjMBTgkUkRhC5QCh0/WF889CNzpCCe3Z97lHu243yPv0hxriGyD2xIiZarlDCM
	 1tEnjVkQf4WAjIR7/FVf1FDB0GsEddjH4ywLmFte+NNCIux+uI/NOXjikL3SM3gqyV
	 dFytOLZkWslPrwjzHAUl72SLPSEw6RHcr2m0D/hpgUg2hY9ekfvpZBZupZRp4DhgMy
	 lUf9RUusXhZFg==
From: Oliver Upton <oupton@kernel.org>
To: maz@kernel.org,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	gra@linux.ibm.com,
	borntraeger@linux.ibm.com,
	frankja@linux.ibm.com,
	imbrenda@linux.ibm.com,
	david@kernel.org,
	hca@linux.ibm.com,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	svens@linux.ibm.com,
	fritz@linux.ibm.com,
	ggala@linux.ibm.com,
	hari55@linux.ibm.com,
	brueckner@linux.ibm.com,
	nrb@linux.ibm.com,
	Ulrich.Weigand@de.ibm.com,
	arnd@arndb.de,
	pbonzini@redhat.com,
	Steffen Eiden <seiden@linux.ibm.com>
Cc: Oliver Upton <oupton@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: Re: [PATCH] arm64: Remove unused gicv5 include
Date: Fri,  4 Dec 2026 11:53:59 -0800
Message-ID: <179641403539.214346.11211971083613352559.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204125945.4088167-1-seiden@linux.ibm.com>
References: <20261204125945.4088167-1-seiden@linux.ibm.com>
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

On Fri, 04 Dec 2026 13:59:45 +0100, Steffen Eiden wrote:
> The removed include was not used anyways and hinders s390 to include
> this header.
> 
> 

Applied to next, thanks!

[1/1] arm64: Remove unused gicv5 include
      https://git.kernel.org/kvmarm/kvmarm/c/d741c7a99fce

--
Best,
Oliver
